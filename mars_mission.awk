BEGIN {
    max_duration = 0
    security_code = ""
}

# Skip comment lines, system lines, checkpoint lines, and empty lines
/^#/ { next }
/^SYSTEM:/ { next }
/^CONFIG:/ { next }
/^CHECKSUM:/ { next }
/^CHECKPOINT:/ { next }
/^$/ { next }

# Process data lines
NF >= 8 {
    # Clean up whitespace from fields
    for(i=1; i<=NF; i++) {
        gsub(/^[ \t]+|[ \t]+$/, "", $i)
    }
    
    # Check if destination is Mars and status is Completed
    if ($3 == "Mars" && $4 == "Completed") {
        duration = $6
        if (duration > max_duration) {
            max_duration = duration
            security_code = $8
        }
    }
}

END {
    if (security_code != "") {
        print "Longest successful Mars mission duration:", max_duration, "days"
        print "Security code:", security_code
    } else {
        print "No completed Mars missions found"
    }
}
