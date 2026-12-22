#include <Server.h>
#include <Http.h>

#include <netinet/in.h>
#include <sys/socket.h>
#include <sys/types.h>
#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>


void server_serve(Server server) {
    int new_socket;
    int addrlen = sizeof(server.address);
    pid_t pid;

    while(1) {
        if ((new_socket = accept(server.socket, (struct sockaddr *)&server.address, (socklen_t*)&addrlen)) < 0) {
            perror("accept");
            exit(EXIT_FAILURE);
        }

        pid = fork();
        if (pid == 0) {
            Request* request = parse_request(new_socket);
            if (request == NULL) {
                close(new_socket);
                exit(EXIT_FAILURE);
            }

            route_handle(&server, new_socket, request);

            free(request->timestamp);
            free(request);
            close(new_socket);
            exit(EXIT_SUCCESS);
        } else if (pid < 0) {
            perror("fork");
            exit(EXIT_FAILURE);
        } else {
            close(new_socket);
        }
    }
}

void server_close(Server server) {
    if (!server.listening) {
        perror("Server is not listening");
        return;
    }

    close(server.socket);
    server.listening = false;
}

Server server_new(int interface, int port, int max_connection) {
    Server server;
    server.interface = interface; // INADDR_ANY or INADDR_LOOPBACK
    server.port = port;
    server.max_connection = max_connection;
    server.routes_count = 0;

    server.address.sin_family = AF_INET;
    server.address.sin_addr.s_addr = interface;
    server.address.sin_port = htons(port);

    if ((server.socket = socket(AF_INET, SOCK_STREAM, 0)) == 0) {
        perror("socket failed");
        exit(EXIT_FAILURE);
    }

    if (bind(server.socket, (struct sockaddr *)&server.address, sizeof(server.address)) < 0) {
        perror("bind failed");
        exit(EXIT_FAILURE);
    }

    if (listen(server.socket, max_connection) < 0) {
        perror("listen");
        exit(EXIT_FAILURE);
    }

    server.listening = true;
    return server;
}

Route* route_new(Server* server, char* path, void (*handler)(Request*, int), char match_rule) {
    if (server->routes_count >= MAX_ROUTES) {
        return NULL;
    }

    Route* route = &server->routes[server->routes_count];
    route->path = path;
    route->handler = handler;
    route->match_rule = match_rule;
    server->routes_count += 1;

    return route;
}

void route_delete(Server* server, Route* route) {
    if (route == NULL || server->routes_count == 0) {
        return;
    }

    int index = -1;
    for (int i = 0; i < server->routes_count; i++) {
        if (&server->routes[i] == route) {
            index = i;
            break;
        }
    }

    if (index == -1) {
        return;
    }

    for (int i = index; i < server->routes_count - 1; i++) {
        server->routes[i] = server->routes[i + 1];
    }

    memset(&server->routes[server->routes_count - 1], 0, sizeof(Route));
    server->routes_count -= 1;
}

Route* route_find(Server* server, char* path) {
    for (int i = 0; i < server->routes_count; i++) {    
        Route* route = &server->routes[i];
        if (route->match_rule == ROUTE_EXACT && strcmp(route->path, path) == 0) {
            return route;
        }

        if (route->match_rule == ROUTE_STARTS_WITH && strncmp(route->path, path, strlen(route->path)) == 0) {
            return route;
        }

        if (route->match_rule == ROUTE_ENDS_WITH && strcmp(route->path, path + strlen(path) - strlen(route->path)) == 0) {
            return route;
        }

        if (route->match_rule == ROUTE_CONTAINS && strstr(path, route->path) != NULL) {
            return route;
        }
    }

    return NULL;
}

int route_handle(Server* server, int socket, Request* request) {
    time_t now = time(NULL);
    char date_str[32];
    strftime(date_str, sizeof(date_str), "%Y-%m-%d %H:%M:%S", localtime(&now));
    printf("[%s] %s %s\n", date_str, request->method, request->path);

    Route* route = route_find(server, request->path);
    if (route == NULL) {
        handler_404(request, socket);
        return -1;
    }

    route->handler(request, socket);
    return 0;
}
