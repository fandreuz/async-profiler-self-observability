FROM amazoncorretto:25-al2023

ARG asprof_version=4.2-8fa4fd0
ENV asprof=async-profiler-${asprof_version}-linux-x64

RUN curl -LO https://github.com/renaissance-benchmarks/renaissance/releases/download/v0.16.0/renaissance-mit-0.16.0.jar
RUN curl -LO https://github.com/async-profiler/async-profiler/releases/download/nightly/${asprof}.tar.gz
RUN yum update -y && \
    yum install -y tar gzip && \
    tar xf ${asprof}.tar.gz && \
    rm ${asprof}.tar.gz

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh
ENV asprof=$asprof
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
