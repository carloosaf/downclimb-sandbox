#!/bin/sh

# Preserve trailing newlines so extra or missing newlines fail the check.
output=$(sh acceptance/message.sh && printf '.') || exit 1

[ "$output" = 'Downclimb acceptance fixture
.' ]
