/* Q63   5 kyu   A comma in the cargo
   Delimited records and quoted fields

   The harbor ledger split one city across two columns. A comma in the place name has shifted the
   dock and cargo count out of position.

   Split raw into city, dock and numeric units. Commas inside a quoted city are part of the name.
   Remove the surrounding double quotes.
   Keep id. A missing dock stays blank, a missing unit count stays missing and zero is a valid
   count.

   Output work.sl_result   id (number), city (text), dock (text), units (number) */

/* Read first   Andrew T. Kuligowski (2015)
   Using INFILE and INPUT Statements to Introduce External Data into SAS
   PDF page 11   https://saslexicon.org/PharmaSUG/2015/PharmaSUG-2015-HT07.pdf#page=11
   A delimiter separates fields only outside quotation marks. Two delimiters in a row preserve an
   empty position.
   Which comma in the first record belongs to the city itself? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id raw :$48.;
  DATALINES;
1 "Lima,PE",A,7
2 Quito,,4
3 "York,UK",B,
4 Oslo,C,0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | city | dock | units
   1 | Lima,PE | A | 7
   2 | Quito | (blank) | 4
   3 | York,UK | B | .
   4 | Oslo | C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch id, raw
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, city CHAR(40), dock CHAR(40), units num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND city = 'Lima,PE' AND dock = 'A' AND units = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND city = 'Quito' AND MISSING(dock) AND units = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND city = 'York,UK' AND dock = 'B' AND MISSING(units)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND city = 'Oslo' AND dock = 'C' AND units = 0) */
