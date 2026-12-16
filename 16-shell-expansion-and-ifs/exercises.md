# Module 16: Practice Exercises

### Exercise 1: Parse a Colon-Separated String Safely
Given `data="prod:us-east-1:10.20.30.40:8080"`, use `IFS=':' read -r env region ip port <<< "$data"` to extract all four values without permanently modifying `$IFS`.

### Exercise 2: Safe Delimited Array Split
Given `paths="/usr/bin:/usr/local/bin:/opt/tools/bin"`, use `IFS=':' read -ra path_list <<< "$paths"` to split the string into an array and print each directory on its own line.
