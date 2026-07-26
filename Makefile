.PHONY: debug clean

CC := gcc
CFLAGS := -Wall -Wextra -pedantic

TARGET_EXEC := main

SRCS := $(shell find . -name '*.c')

$(TARGET_EXEC): $(SRCS)
	$(CC) $^ -o $@ $(CFLAGS)

debug: CFLAGS += -g
debug: $(TARGET_EXEC)

clean:
	rm -f $(TARGET_EXEC)
