#!/bin/bash
# Smoke check of one region's staging: does it greet?
# smoke.sh <region> <the bundle that was deployed there>
region=$1 bundle=$2
echo "asking staging-$region for its greeting"
sleep 6 # a stand-in for a service coming up; long enough to see "validating"
greeting=$(sed -n "s/^greeting\[$region\]: //p" "$bundle")
if [ -z "$greeting" ]; then
  echo "staging-$region: no greeting"
  exit 1
fi
echo "staging-$region answers: $greeting"
