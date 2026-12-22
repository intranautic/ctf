#include <Server.h>
#include <Route.h>
#include <Http.h>

#include <signal.h>

#define MAX_CONNECTION 10

void sigint_handler(int signum) {
    printf("Received SIGNAL %s, shutting down server!\n", strsignal(signum));
    exit(EXIT_SUCCESS);
}

int main(int argc, char** argv) {
    signal(SIGINT, sigint_handler);

    if (argc < 2) {
        printf("Usage: %s <port>\n", argv[0]);
        return 1;
    }

    int port = atoi(argv[1]);
    printf("Starting server on port %d\n", port);
    Server server = server_new(INADDR_ANY, port, MAX_CONNECTION);

    route_new(&server, "/", &handle_index, ROUTE_EXACT);
    route_new(&server, "/contact-us", &handle_contact_us, ROUTE_EXACT);
    route_new(&server, "/favicon.ico", &handle_favicon, ROUTE_EXACT);
    route_new(&server, "/assets/", &handle_assets, ROUTE_STARTS_WITH);

    server_serve(server);
    server_close(server);
    return 0;
}
