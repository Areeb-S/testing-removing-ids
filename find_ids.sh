# Iterate over all SQL files in the inst/ directory.
for path in $(find inst/ -name "*.sql" -type f)
do
# Raise an error if matches are found matching a 10-character
# upper-case alphanumeric string with quotes e.g. '7PBTR6N98T0KWZZ'
    grep --quiet --null --invert-match -E "'[A-Z0-9]{10}'" "$path"
# If a problem if found, then show the problematic code
    test $? -eq 0 || grep --with-filename --line-number -E "'[A-Z0-9]{10}'" "$path"
done
