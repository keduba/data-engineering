---
title: Remarks
---

- Had to deal with wrong types and empty strings in the code.
- In loader.sql, you find the additions in the SET, CASE clauses.
- Changed the filenames to lowercase.
`rename 'y/A-Z/a-z/`
- Changed headers/column names to lowercase from upper case in the ERP.
`sed '1s/[A-Z]/\L&/g' *.csv` with the -i flag to do it in place.
