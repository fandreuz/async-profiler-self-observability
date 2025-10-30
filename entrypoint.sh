#!/bin/sh
set -eux
while true; do
    java -agentpath:./${asprof}/lib/libasyncProfiler.so=start,all,jfr,file=out.jfr,threads,features=stats,server=8000 -jar renaissance-mit-0.16.0.jar all
    sleep 5
done
