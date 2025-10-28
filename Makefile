# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = main

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(LDFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	@if [ -f ./test_runner ]; then \
		./test_runner; \
	else \
		echo "No test runner found. Implement your tests here."; \
	fi

# Clean target
clean:
	@echo "Cleaning build artifacts..."
	rm -f $(OBJECTS) $(TARGET) *.o

# Phony targets
.PHONY: all build test clean