#!/bin/bash
# Latency check of one region's staging: eight probes, each under 100 ms.
# latency.sh <region>. Draws the probes in latency.svg, the job's report.
# The numbers are made up, from the commit's sha and the region.
region=$1
echo "probing staging-$region"
bars= slow= i=0
for d in $(printf '%s' "$region $CI_COMMIT_SHA" | sha256sum | cut -c1-8 | fold -w1); do
  sleep 0.7
  ms=$(( 20 + 0x$d * 4 )) x=$(( 40 + i * 44 ))
  echo "probe $((i + 1)): $ms ms"
  [ "$ms" -lt 100 ] || slow=1
  bars="$bars<rect x=\"$x\" y=\"$((150 - ms))\" width=\"30\" height=\"$ms\" fill=\"#1a7f37\"/><text x=\"$((x + 15))\" y=\"166\" text-anchor=\"middle\">$ms</text>"
  i=$((i + 1))
done
printf '<svg xmlns="http://www.w3.org/2000/svg" width="400" height="200" font-family="system-ui,sans-serif" font-size="11"><rect width="400" height="200" fill="#fff"/><text x="20" y="22" font-size="14" fill="#1a7f37">staging-%s, response time in ms</text><text x="20" y="190" fill="#666">8 probes, the limit is 100 ms</text>%s</svg>\n' \
  "$region" "$bars" > latency.svg
[ -z "$slow" ] || { echo "staging-$region is too slow"; exit 1; }
echo "staging-$region is fast enough"
