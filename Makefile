CXX      := g++
CXXFLAGS := -std=c++14 -O3 -Wall -Wextra -Icore/include
SRCDIR   := core/src
TESTDIR  := core/tests
BINDIR   := bin

ifeq ($(OS),Windows_NT)
  EXT := .exe
else
  EXT :=
endif

SOURCES      := $(wildcard $(SRCDIR)/*.cpp)
OBJECTS      := $(SOURCES:.cpp=.o)
CORE_OBJECTS := $(filter-out $(SRCDIR)/main.o, $(OBJECTS))

TARGET      := $(BINDIR)/urbantis$(EXT)
TEST_TARGET := $(BINDIR)/test_suite$(EXT)

.PHONY: all test benchmark showcase clean

all: $(TARGET) $(TEST_TARGET)

$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) -o $@ $^

$(TEST_TARGET): $(TESTDIR)/benchmark.cpp $(CORE_OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BINDIR):
	mkdir -p $(BINDIR)

test: $(TEST_TARGET)
	./$(TEST_TARGET)

benchmark: $(TARGET)
	./$(TARGET) --benchmark

showcase: $(TARGET)
	./$(TARGET) --showcase

clean:
	rm -f $(SRCDIR)/*.o $(BINDIR)/urbantis $(BINDIR)/urbantis.exe $(BINDIR)/test_suite $(BINDIR)/test_suite.exe
