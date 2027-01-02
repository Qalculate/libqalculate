#!/bin/sh
# Check diagnostics and exit status in addition to the numeric result.
export LC_ALL=C
check_ratio() {
    status=0
    output=$(./qalc -defaults -s "autoconversion $1" -- "$2" 2>&1) || status=$?
    if test "$status" != "$3"; then
        echo "$1: $2 returned $status, expected $3: $output"
        exit 1
    fi
    if test "$status" = 1; then
        echo "$output" | grep -q 'Logarithmic ratio units' || exit 1
    fi
}

check_ratio optimal 0.01bel 1
check_ratio optimal 1centibel 1
check_ratio optimal 100centibel 1
check_ratio optimal kilobel 1
check_ratio optimal -1centibel 1
check_ratio optimal -centibel 1
check_ratio optimal -bel 1
check_ratio optimal 1kNp 0
check_ratio optimal -kNp 0
check_ratio optimal 1cm 0
check_ratio optimal -cm 0
check_ratio none 1centibel 0
check_ratio none -centibel 0
