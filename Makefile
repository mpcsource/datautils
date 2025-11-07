CC = gcc
CFLAGS = -Iinclude -Wall -Wextra  -std=c11

SRC_DIR = src
OBJ_DIR = obj
LIB_DIR = lib
INCLUDE_DIR = include

SRC = $(wildcard $(SRC_DIR)/*.c)
OBJ = $(SRC:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)
LIB_STATIC = $(LIB_DIR)/libdatautils.a

all: $(LIB_STATIC)

$(LIB_STATIC): $(OBJ) | $(LIB_DIR)
	ar rcs $@ $^

# Compile each .c file to .o
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Ensure directories exist
$(OBJ_DIR) $(LIB_DIR):
	mkdir -p $@

# Install to system (optional)
install:
	cp -r $(INCLUDE_DIR)/* /usr/local/include/
	cp $(LIB_STATIC) /usr/local/lib/

# Clean build artifacts
clean:
	rm -rf $(OBJ_DIR) $(LIB_DIR)
