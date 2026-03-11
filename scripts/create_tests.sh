#!/usr/bin/env bash

mkdir inst

mkdir inst/test1
echo "line one" > inst/test1/test1.sql
echo "line two" >> inst/test1/test1.sql
echo "line three" >> inst/test1/test1.sql

#contains id without quotes
mkdir inst/test2
echo "line one"> inst/test2/test2.sql
secret=$(scripts/make_secrets.sh);
echo "$secret" > .secrets;
echo "line two $secret" >> inst/test2/test2.sql
echo "line three" >> inst/test2/test2.sql

#contains id with quotes and other lines
mkdir inst/test3
echo "line one"> inst/test3/test3.sql
secret=$(scripts/make_secrets.sh);
echo "$secret" >> .secrets;
echo "line two'$secret'" >> inst/test3/test3.sql
echo "line three" >> inst/test3/test3.sql

#contains id with quotes, single line
mkdir inst/test4
secret=$(scripts/make_secrets.sh);
echo "$secret" >> .secrets;
echo "line one '$secret'" > inst/test4/test4.sql

#empty
mkdir inst/test5
touch inst/test5/test5.sql

echo "Created 5 test files"
