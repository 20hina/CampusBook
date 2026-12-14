FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends g++ make python3 valgrind
WORKDIR /demo
COPY core/ core/
COPY RUN.sh .
RUN make -C core
CMD ["sh","RUN.sh"]
