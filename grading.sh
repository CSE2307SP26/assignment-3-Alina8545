#!/bin/bash

EXPECTED=$1
OUTFILE=$2
DEADLINE="2026-02-12 10:00:00 -0600"

while read KEY
do
    git clone https://github.com/CSE2307SP26/${KEY}.git
    cd ${KEY}

    git checkout cipher

    COMMIT=$(git rev-list -n 1 --before="$DEADLINE" cipher)

        git checkout $COMMIT

        javac Cipher.java
        java Cipher

        if diff $EXPECTED $OUTFILE ; then
            echo "$KEY 1"
        else
            echo "$KEY 0"
        fi
done
