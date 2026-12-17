#!/usr/bin/env bash
# Run any class with a main method.
# Usage: ./run.sh src/main/java/com/mypractice/java8/chap4/StreamBasic.java
#    or: ./run.sh com.mypractice.java8.chap4.StreamBasic
set -euo pipefail
cd "$(dirname "$0")"

if [[ $# -lt 1 ]]; then
  echo "Usage: ./run.sh <path/to/File.java | fully.qualified.ClassName>" >&2
  exit 1
fi

arg="$1"
if [[ "$arg" == *.java ]]; then
  cls="${arg#*src/main/java/}"
  cls="${cls%.java}"
  cls="${cls//\//.}"
else
  cls="$arg"
fi

mvn -q -B compile
echo "▶ Running $cls"
java -cp target/classes "$cls"
