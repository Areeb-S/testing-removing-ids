#!/usr/bin/env bash
bold=$(tput bold)
normal=$(tput sgr0)
echo -e "\n${bold}Creating test files.${normal}\n"
scripts/create_tests.sh

echo -e "\n${bold}Running Script${normal}\n"
./find_ids.sh 2>&1 | tee .output

echo -e "\n${bold}Running tests${normal}\n"
secrets=($(cat .secrets));
NC="\033[0m"
gr="\033[0;32m"
re="\033[0;31m"

echo "Secret 1: 10 digit Alphanumeric with no quotes."
cat inst/test2/test2.sql
grep --quiet ${secrets[0]} .output \
&& echo -e "${gr}Sucess${NC}" \
|| echo -e "${re}Failed${NC}" ;
echo

echo "Secret 2: 10 digit Alphanumeric with quotes and other lines."
cat inst/test3/test3.sql
grep --quiet ${secrets[1]} .output \
&& echo -e "${gr}Sucess${NC}" \
|| echo -e "${re}Failed${NC}" ;
echo

echo "Secret 3: 10 digit Alphanumeric with quotes in a single line."
cat inst/test4/test4.sql
grep --quiet ${secrets[2]} .output \
&& echo -e "${gr}Sucess${NC}" \
|| echo -e "${re}Failed${NC}" ;

echo -e "\n${bold}Cleaning${normal}\n"
scripts/clean.sh
