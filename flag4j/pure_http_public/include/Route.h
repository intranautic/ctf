#ifndef ROUTE_H
#define ROUTE_H

#include <Http.h>
#include <string.h>
#include <stdio.h>
#include <stdlib.h>

#define ROUTE_STARTS_WITH 1
#define ROUTE_ENDS_WITH 2
#define ROUTE_CONTAINS 3
#define ROUTE_EXACT 4

typedef struct Route {
    char* path;
    void (*handler)(Request*, int);
    char match_rule;
} Route;

void handle_index(Request* request, int socket);
void handle_contact_us(Request* request, int socket);
void handle_assets(Request* request, int socket);
void handle_favicon(Request* request, int socket);
void handler_404(Request* request, int socket);

#endif