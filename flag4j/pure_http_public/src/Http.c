#include <Http.h>

#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <netinet/in.h>
#include <ctype.h>
#include <sys/socket.h>
#include <time.h>

#define CRLF "\r\n"
#define MIN(a, b) ((a) < (b) ? (a) : (b))


char* trim(char *str) {
    if (str == NULL) return NULL;
    int len = strlen(str);

    while(isspace(str[len - 1])) --len;
    while(*str && isspace(*str)) ++str, --len;

    return strndup(str, len);
}

void parse_request_headline(Request* request, char* headline) {
    char* token = strtok(headline, " ");
    request->method = token;

    token = strtok(NULL, " ");
    if (token == NULL) return;
    request->full_path = strdup(token);
    char* path_end = strchr(token, '?');
    if (path_end != NULL) {
        *path_end = '\0';
        request->query = path_end + 1;
    } else {
        request->query = "";
    }
    request->path = token;

    token = strtok(NULL, " ");
    request->version = token;
}

void parse_request_headers(Request* request, char* headers) {
    char* token = strtok(headers, CRLF);

    while (token != NULL) {
        char* key = token;
        char* value = strchr(token, ':');
        if (value != NULL) {
            *value = '\0';
            value++;
            char* end = strchr(value, '\r');
            if (end != NULL) {
                *end = '\0';
            }
        }
        insert_header(request, key, value);
        token = strtok(NULL, CRLF);
    }
}

void parse_request_query(Request* request, char* query) {
    char* token = strtok(query, "&");

    while (token != NULL) {
        char* key = token;
        char* value = strchr(token, '=');
        if (value != NULL) {
            *value = '\0';
            value++;
        }
        insert_query_param(request, key, value);
        token = strtok(NULL, "&");
    }
}

void parse_request_body(Request* request, char* body) {
    char* token = strtok(body, "&");

    while (token != NULL) {
        char* key = token;
        char* value = strchr(token, '=');
        if (value != NULL) {
            *value = '\0';
            value++;
        }
        insert_body_param(request, key, value);
        token = strtok(NULL, "&");
    }
}

Request* parse_request(int socket) {
    char buffer[MAX_REQUEST_SIZE];
    recv(socket, buffer, MAX_REQUEST_SIZE, 0);

    Request* request = malloc(sizeof(Request));
    bzero(request, sizeof(Request));

    request->timestamp = malloc(16);
    snprintf(request->timestamp, 16, "%015lx", time(NULL));

    char* headline_end = strstr(buffer, CRLF);
    if (headline_end != NULL) {
        *headline_end = '\0';
        parse_request_headline(request, buffer);
        if (request->method == NULL || request->path == NULL || request->version == NULL) {
            return NULL;
        }

        char* headers_end = strstr(headline_end + 2, CRLF CRLF);
        if (headers_end != NULL) {
            *headers_end = '\0';
            parse_request_headers(request, headline_end + 2);

            char* body = headers_end + 4;
            parse_request_body(request, body);
        }
    }

    if (request->query == NULL) {
        request->query = "";
    } else {
        parse_request_query(request, strdup(request->query));
    }
    request_dump(request);

    return request;
}

void insert_header(Request* request, char* key, char* value) {
    if (request->headers_count >= MAX_HEADERS) {
        return;
    }

    Dict* header = &request->headers[request->headers_count];
    header->key = trim(key);
    header->value = trim(value);
    request->headers_count++;
}

void insert_query_param(Request* request, char* key, char* value) {
    if (request->query_params_count >= MAX_PARAMS) {
        return;
    }

    Dict* query_param = &request->query_params[request->query_params_count];
    query_param->key = trim(key);
    query_param->value = trim(value);
    request->query_params_count++;
}

void insert_body_param(Request* request, char* key, char* value) {
    if (request->body_params_count >= MAX_HEADERS) {
        return;
    }

    Dict* body_param = &request->body_params[request->body_params_count];
    body_param->key = trim(key);
    body_param->value = trim(value);
    request->body_params_count++;
}

char* content_type_from_extension(char *file_path) {
    if (file_path == NULL) return "text/plain";
    char *extension = strrchr(file_path, '.');
    if (extension == NULL) {
        return "text/plain";
    }

    if (strcmp(extension, ".html") == 0) {
        return "text/html";
    } else if (strcmp(extension, ".css") == 0) {
        return "text/css";
    } else if (strcmp(extension, ".js") == 0) {
        return "application/javascript";
    } else if (strcmp(extension, ".jpg") == 0 || strcmp(extension, ".jpeg") == 0) {
        return "image/jpeg";
    } else if (strcmp(extension, ".png") == 0) {
        return "image/png";
    } else if (strcmp(extension, ".gif") == 0) {
        return "image/gif";
    } else if (strcmp(extension, ".svg") == 0) {
        return "image/svg+xml";
    } else if (strcmp(extension, ".ico") == 0) {
        return "image/x-icon";
    } else {
        return "text/plain";
    }
}

void send_render_file(int socket, int status_code, char* file_path) {
    FILE *file = fopen(file_path, "r");
    if (file == NULL) {
        send_raw_html(socket, 404, "File not found");
        return;
    }

    fseek(file, 0, SEEK_END);
    long file_size = ftell(file);
    fseek(file, 0, SEEK_SET);

    char response[MAX_RESPONSE_SIZE];
    char *content_type = content_type_from_extension(file_path);
    snprintf(
        response, MAX_RESPONSE_SIZE,
        "HTTP/1.1 %d OK" CRLF "Content-Type: %s" CRLF "Content-Length: %ld" CRLF CRLF,
        status_code, content_type, file_size
    );
    send(socket, response, strlen(response), 0);

    char buffer[MAX_RESPONSE_SIZE];
    size_t bytes_read;
    while ((bytes_read = fread(buffer, 1, MAX_RESPONSE_SIZE, file)) > 0) {
        send(socket, buffer, bytes_read, 0);
    }

    fclose(file);
}

void send_raw_html(int socket, int status_code, char* response_body) {
    char response_header[MAX_RESPONSE_SIZE];
    snprintf(
        response_header, MAX_RESPONSE_SIZE,
        "HTTP/1.1 %d OK" CRLF
        "Content-Type: text/html" CRLF
        "Content-Length: %ld" CRLF CRLF,
        status_code, strlen(response_body)
    );
    send(socket, response_header, strlen(response_header), 0);

    for (size_t i = 0; i < strlen(response_body); i += MAX_RESPONSE_SIZE) {
        size_t chunk_size = MIN(MAX_RESPONSE_SIZE, strlen(response_body) - i);
        send(socket, response_body + i, chunk_size, 0);
    }
}

void remove_newline(char* str) {
    if (str == NULL) return;

    for (char *p = str; *p != '\0'; p++) {
        if (*p == '\n') *p = '\0';
    }
}

void request_dump(Request* request) {
    if (request == NULL) return;

    char request_id[16];
    strcpy(request_id, request->timestamp);
    remove_newline(request_id);

    puts("=============== Request Dump ===============");
    printf("Request ID: %s\n", request_id);
    printf("Method: %s\n", request->method);
    printf("Path: %s\n", request->path);
    printf("Full Path: %s\n", request->full_path);
    printf("Query: %s\n", request->query);
    printf("Version: %s\n", request->version);

    printf("Headers:\n");
    for (int i = 0; i < request->headers_count; i++) {
        printf("\t%s: %s\n", request->headers[i].key, request->headers[i].value);
    }

    printf("Query Params:\n");
    for (int i = 0; i < request->query_params_count; i++) {
        printf("\t%s: %s\n", request->query_params[i].key, request->query_params[i].value);
    }

    printf("Body Params:\n");
    for (int i = 0; i < request->body_params_count; i++) {
        printf("\t%s: %s\n", request->body_params[i].key, request->body_params[i].value);
    }
}

char* get_header(Request* request, char* key) {
    if (key == NULL) return NULL;

    for (int i = 0; i < request->headers_count; i++) {
        if (strcmp(request->headers[i].key, key) == 0) {
            return strdup(request->headers[i].value);
        }
    }

    return NULL;
}

char* get_query_param(Request* request, char* key) {
    if (key == NULL) return NULL;

    for (int i = 0; i < request->query_params_count; i++) {
        if (strcmp(request->query_params[i].key, key) == 0) {
            return strdup(request->query_params[i].value);
        }
    }

    return NULL;
}

char* get_body_param(Request* request, char* key) {
    if (key == NULL) return NULL;

    for (int i = 0; i < request->body_params_count; i++) {
        if (strcmp(request->body_params[i].key, key) == 0) {
            return strdup(request->body_params[i].value);
        }
    }

    return NULL;
}