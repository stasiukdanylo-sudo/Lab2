CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -fPIC
AR := ar
ARFLAGS := rcs

LIB_NAME := libcalculator.a
TARGET := calculator

LIB_OBJ := calculator.o
APP_OBJ := main.o

.PHONY: all clean

all: $(TARGET)

$(LIB_NAME): $(LIB_OBJ)
	$(AR) $(ARFLAGS) $@ $^

$(TARGET): $(APP_OBJ) $(LIB_NAME)
	$(CXX) $(CXXFLAGS) -o $@ $(APP_OBJ) -L. -lcalculator

calculator.o: calculator.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c $< -o $@

main.o: main.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(LIB_OBJ) $(APP_OBJ) $(LIB_NAME) $(TARGET)