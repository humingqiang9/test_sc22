# 编译目标
CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# 默认目标
all: $(TARGET)

# 编译程序
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# 编译源文件为对象文件
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 清理目标
clean:
	rm -f $(OBJECTS) $(TARGET)

# 清理所有生成的文件
distclean: clean
	rm -f *.o *.a *.so

# 重新编译
rebuild: clean all

# 显示帮助信息
help:
	@echo "可用目标:"
	@echo "  all      - 编译程序 (默认)"
	@echo "  clean    - 清理对象文件和可执行文件"
	@echo "  distclean - 完全清理"
	@echo "  rebuild  - 重新编译"
	@echo "  help     - 显示此帮助信息"