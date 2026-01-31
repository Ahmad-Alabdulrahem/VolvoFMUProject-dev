# Use a base image with necessary build tools
FROM ubuntu:20.04

# Set environment variables to avoid tzdata prompts and set timezone to Sweden
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Europe/Stockholm

# Install dependencies
RUN apt-get update && apt-get install -y \
    cmake \
    build-essential \
    git \
    tzdata \
    && rm -rf /var/lib/apt/lists/*

# Clone Unity framework
RUN git clone https://github.com/ThrowTheSwitch/Unity.git /usr/local/include/Unity

# Set the working directory for the project
WORKDIR /app

# Copy the project files
COPY . .

# List the contents of the project to check files are copied
RUN ls -la /app
RUN ls -la /app/src
RUN ls -la /app/tests
RUN ls -la /app/include

# Build the project
RUN cmake -Bbuild -H. \
    && cmake --build build

# List the contents of the build directory to confirm tests executable
RUN ls -la build  # This should list the 'tests' executable in the build directory

# Run tests as part of the build process using ctest
RUN cd build && ctest --output-on-failure

# Set the entrypoint for the built application
ENTRYPOINT ["build/ContainerDemo"]
