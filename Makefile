# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

# Compile .cpp files to .o files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (placeholder - customize based on your testing framework)
test:
	@echo "Running tests..."
	# Add your test command here, for example:
	# ./run_tests
	# Or if using a testing framework like Google Test:
	# ./test_runner
	@echo "Tests completed!"

# Clean target
clean:
	@echo "Cleaning up..."
	rm -f $(OBJECTS)
	rm -f $(TARGET)
	@echo "Clean completed!"

# Additional clean options
distclean: clean
	rm -f *~ *.bak

# Phony targets
.PHONY: all build test clean distclean