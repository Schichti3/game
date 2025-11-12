TARGET = test-game
SRC = $(shell find ./src -name '*.c')
INC = $(addprefix -I,$(shell find ./src -type d))
CC = gcc
RAYLIB_FLAGS = -I/usr/include -L/usr/lib -lraylib

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(SRC) -o $@ $(INC) $(RAYLIB_FLAGS)

clean:
	rm -rf $(TARGET) ./result

install:
	mkdir -p $(DESTDIR)/bin
	cp $(TARGET) $(DESTDIR)/bin
