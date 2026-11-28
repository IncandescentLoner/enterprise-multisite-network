#!/bin/bash
for n in hq branch cloud; do ip netns pids "$n" | xargs -r kill; ip netns del "$n"; done
