CC = gcc
CFLAGS = -Iinclude -fstack-protector-strong # -Wall -Wextra
LDFLAGS =

BIN_DIR = bin
OBJ_DIR = obj
INC_DIR = include
SRC_DIR = src

SRCS = $(wildcard $(SRC_DIR)/*.c)
OBJS = $(patsubst $(SRC_DIR)/%.c, $(OBJ_DIR)/%.o, $(SRCS))

all: $(BIN_DIR)/server

debug: CFLAGS += -g -O0
debug: $(BIN_DIR)/server-debug

$(BIN_DIR)/server: $(OBJS)
	@mkdir -p $(BIN_DIR)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(INC_DIR)/*.h

$(BIN_DIR)/server-debug: $(OBJS)
	@mkdir -p $(BIN_DIR)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(INC_DIR)/*.h

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(OBJ_DIR)
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -rf $(BIN_DIR) $(OBJ_DIR)
