#!/bin/bash

for dd in 11 12 13 14 15 16 17 18 19 20; do
 day=202511$dd
 get_ARAFS_from_HPSS.sh $day 00
done
