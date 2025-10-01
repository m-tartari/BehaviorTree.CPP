FROM ubuntu:24.04
ENV DEBIAN_FRONTEND noninteractive

RUN apt-get update && \
    apt-get -y install build-essential cmake ccache python3-pip git && \
    rm -rf /var/lib/apt/lists/*

RUN pip install conan --break-system-packages

USER 1000
COPY --chown=1000:1000 . /workspaces/BehaviorTree.CPP
WORKDIR /workspaces/BehaviorTree.CPP/build

RUN conan profile detect
RUN conan install .. --output-folder=. --build=missing --profile:build=default
RUN cmake .. -DCMAKE_TOOLCHAIN_FILE="conan_toolchain.cmake"
RUN cmake --build . --parallel || cmake --build .

# This command runs your application, comment out this line to compile only
CMD ["/workspaces/BehaviorTree.CPP/build/examples/t11_groot_howto"]
