#!/bin/sh
set -eux
java -agentpath:/etc/async-profiler/build/lib/libasyncProfiler.so=start,file=out.jfr,features=stats,server=8000 -jar renaissance-mit-0.16.0.jar ${bench} --run-seconds 7200
