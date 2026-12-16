#!/usr/bin/env bash
# ==============================================================================
# Script Name:  02-csv-and-xargs-pipelines.sh
# Description:  Demonstrates CSV aggregation with awk and batch execution with xargs.
# Usage:        chmod +x 02-csv-and-xargs-pipelines.sh && ./02-csv-and-xargs-pipelines.sh
# ==============================================================================

WORK_DIR=$(mktemp -d)
CSV_FILE="$WORK_DIR/sales.csv"

cat <<'EOF' > "$CSV_FILE"
order_id,department,amount,status
1001,Engineering,450.00,PAID
1002,Marketing,120.50,PENDING
1003,Engineering,890.00,PAID
1004,Sales,310.00,PAID
1005,Marketing,200.00,CANCELLED
1006,Engineering,150.00,PAID
EOF

# 1. awk: Grouping & Summing CSV Data by Department (PAID orders only)
echo "=== 1. Revenue by Department (PAID Orders) ==="
awk -F',' '
NR > 1 && $4 == "PAID" {
    dept_total[$2] += $3
    grand_total += $3
}
END {
    for (dept in dept_total) {
        printf "%-15s $%.2f\n", dept ":", dept_total[dept]
    }
    print "-------------------------"
    printf "%-15s $%.2f\n", "GRAND TOTAL:", grand_total
}' "$CSV_FILE"

# 2. xargs: Safe Batch Processing with Placeholders (-I {})
echo ""
echo "=== 2. Batch Processing with xargs ==="
mkdir -p "$WORK_DIR/incoming" "$WORK_DIR/processed"
touch "$WORK_DIR/incoming/report 1.txt" "$WORK_DIR/incoming/report 2.txt"

# -print0 and -0 handle filenames containing spaces safely
find "$WORK_DIR/incoming" -type f -name "*.txt" -print0 | \
    xargs -0 -I {} cp "{}" "$WORK_DIR/processed/"

echo "Files copied to processed/:"
ls -1 "$WORK_DIR/processed"

rm -rf "$WORK_DIR"
exit 0
