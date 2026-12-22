#include <Route.h>


void handle_index(Request* request, int socket) {
    if (strcmp(request->method, "GET") != 0) {
        send_raw_html(socket, 405, "405 Method Not Allowed");
        return;
    }

    send_render_file(socket, 200, "public/index.html");
}

void handle_contact_us(Request* request, int socket) {
    if (strcmp(request->method, "GET") == 0) {
        send_render_file(socket, 200, "public/contact_us.html");
    } else if (strcmp(request->method, "POST") == 0) {
        char *email = get_body_param(request, "email");
        if (email == NULL) {
            send_raw_html(socket, 400, "400 Bad Request");
            return;
        }

        char buffer[32];
        snprintf(buffer, sizeof(buffer), "We will contact you at '%s'.", email);

        FILE* file = fopen("logs/contacts.log", "a");
        fprintf(file, buffer);
        fclose(file);

        send_raw_html(socket, 200, buffer);
    } else {
        send_raw_html(socket, 405, "405 Method Not Allowed");
    }
}

void handle_assets(Request* request, int socket) {
    if (strcmp(request->method, "GET") != 0) {
        send_raw_html(socket, 405, "405 Method Not Allowed");
        return;
    }

    char *asset_path = request->path + strlen("/assets/");
    if (strstr(asset_path, "..") != NULL) {
        send_raw_html(socket, 403, "403 Forbidden");
        return;
    }
    send_render_file(socket, 200, asset_path);
}

void handle_favicon(Request* request, int socket) {
    if (strcmp(request->method, "GET") != 0) {
        send_raw_html(socket, 405, "405 Method Not Allowed");
        return;
    }

    send_render_file(socket, 200, "public/img/favicon.ico");
}

void handler_404(Request* request, int socket) {
    (void) request;
    send_raw_html(socket, 404, "404 Not Found");
}