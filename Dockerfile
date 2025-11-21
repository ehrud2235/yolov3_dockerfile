FROM ubuntu:latest
RUN apt-get update && \
    apt-get install -y \
    build-essential \
    cmake \
    git \
    wget \
    && rm -rf /var/lib/apt/lists/*
RUN git clone https://github.com/pjreddie/darknet && \
    cd darknet && \
    make && \
    wget https://data.pjreddie.com/files/yolov3.weights

WORKDIR /darknet

COPY run.sh .
RUN chmod +x run.sh

ENTRYPOINT ["./run.sh"]
