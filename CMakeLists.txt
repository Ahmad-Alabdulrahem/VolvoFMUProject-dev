cmake_minimum_required(VERSION 3.15)
project(ContainerDemo VERSION 1.0 LANGUAGES C)

# Set C standard
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED True)

# Include directories
include_directories(include)
include_directories(/usr/local/include/Unity/src)  # Point to Unity's location

# Source files for the main application
add_executable(ContainerDemo src/main.c src/addition.c)

# Add Unity's source code (unity.c)
add_library(Unity STATIC /usr/local/include/Unity/src/unity.c)

# Add Unity-based tests
add_executable(tests tests/test_addition.c src/addition.c)

# Link Unity to the tests executable
target_link_libraries(tests PRIVATE Unity)

# Enable testing
enable_testing()

# Register the tests with CMake
add_test(NAME TestAddition COMMAND tests)
