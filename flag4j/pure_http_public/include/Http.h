#ifndef HTTP_H
#define HTTP_H

#define MAX_REQUEST_SIZE 8192
#define MAX_RESPONSE_SIZE 8192
#define MAX_PARAMS 32
#define MAX_HEADERS 64

typedef struct Dict {
    char* key;
    char* value;
} Dict;

typedef struct Request {
    char* method;
    char* path;
    char* full_path;
    char* query;
    char* version;

    Dict headers[MAX_HEADERS];
    Dict query_params[MAX_PARAMS];
    Dict body_params[MAX_PARAMS];

    char* timestamp;

    int headers_count;
    int query_params_count;
    int body_params_count;
} Request;

char* trim(char *str);

Request* parse_request(int socket);
void parse_request_headline(Request* request, char* headline);
void parse_request_headers(Request* request, char* headers);
void parse_request_query(Request* request, char* query);
void parse_request_body(Request* request, char* body);

void insert_header(Request* request, char* key, char* value);
void insert_query_param(Request* request, char* key, char* value);
void insert_body_param(Request* request, char* key, char* value);

char* content_type_from_extension(char *file_path);
void send_render_file(int socket, int status_code, char* file_path);
void send_raw_html(int socket, int status_code, char* response_body);

void request_dump(Request* request);

char* get_header(Request* request, char* key);
char* get_query_param(Request* request, char* key);
char* get_body_param(Request* request, char* key);

#endif