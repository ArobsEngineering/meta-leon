#!/bin/sh

# Initialize variables to store counts
total_expected_passes=0
total_unexpected_failures=0
total_expected_failures=0
total_known_failures=0
total_unresolved_testcases=0
total_untested_testcases=0
total_unsupported_tests=0
total_duplicate_test_names=0

# Loop through the generated files and aggregate the counts
# Read the file list from a here-document, not a pipe: a piped while loop
# runs in a subshell and its totals would be lost.
while read -r file; do
    echo "Processing file: $file"

    # Extract numbers from each line and add them to the respective total
    while read -r line; do
        case "$line" in
        *"# of expected passes"*) total_expected_passes=$((total_expected_passes + $(echo "$line" | awk '{print $NF}')));;
        *"# of unexpected failures"*) total_unexpected_failures=$((total_unexpected_failures + $(echo "$line" | awk '{print $NF}')));;
        *"# of expected failures"*) total_expected_failures=$((total_expected_failures + $(echo "$line" | awk '{print $NF}')));;
        *"# of known failures"*) total_known_failures=$((total_known_failures + $(echo "$line" | awk '{print $NF}')));;
        *"# of unresolved testcases"*) total_unresolved_testcases=$((total_unresolved_testcases + $(echo "$line" | awk '{print $NF}')));;
        *"# of untested testcases"*) total_untested_testcases=$((total_untested_testcases + $(echo "$line" | awk '{print $NF}')));;
        *"# of unsupported tests"*) total_unsupported_tests=$((total_unsupported_tests + $(echo "$line" | awk '{print $NF}')));;
        *"# of duplicate test names"*) total_duplicate_test_names=$((total_duplicate_test_names + $(echo "$line" | awk '{print $NF}')));;

        esac
    done < "$file"
done <<EOF
$(find "$1" -name "*.sum")
EOF

# Display the total counts
echo "Total Expected Passes: $total_expected_passes"
echo "Total Unexpected Failures: $total_unexpected_failures"
echo "Total Expected Failures: $total_expected_failures"
echo "Total Known Failures: $total_known_failures"
echo "Total Unresolved Testcases: $total_unresolved_testcases"
echo "Total Untested Testcases: $total_untested_testcases"
echo "Total Unsupported Tests: $total_unsupported_tests"
echo "Total Duplicate Test Names: $total_duplicate_test_names"


