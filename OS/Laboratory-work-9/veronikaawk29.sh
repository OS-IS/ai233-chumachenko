#!/bin/bash

ls -l | awk '
NR==29 {
    print $9, $3
}
'


