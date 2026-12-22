#ifndef SERVER_H
#define SERVER_H

#include <Route.h>
#include <Http.h>

#include <netinet/in.h>
#include <sys/socket.h>
#include <sys/types.h>
#include <unistd.h>
#include <stdbool.h>

#define MAX_ROUTES 256

typedef struct Server {
    int interface;
    int port;
    int max_connection;

    bool listening;

    struct sockaddr_in address;
    int socket;

    struct Route routes[MAX_ROUTES];
    int routes_count;
} Server;

Server server_new(int interface, int port, int max_connection);
void server_serve(Server server);
void server_close(Server server);

Route* route_new(Server* server, char* path, void (*handler)(Request*, int), char match_rule);
void route_delete(Server* server, Route* route);
Route* route_find(Server* server, char* path);
int route_handle(Server* server, int socket, Request* request);

#endif