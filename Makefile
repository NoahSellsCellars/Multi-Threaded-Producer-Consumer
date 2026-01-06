CC = gcc
CFLAGS = -Wall -O2 -g
LDLIBS = -lpthread
TARGET = main
SRCS = main.c

.PHONY: all
all: $(TARGET)

$(TARGET): $(SRCS)
	$(CC) $(CFLAGS) -o $@ $^ $(LDLIBS)

.PHONY: run
run: all
	./$(TARGET)

.PHONY: clean
clean:
	rm -f $(TARGET) output.txt