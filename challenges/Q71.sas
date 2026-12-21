/* Q71   6 kyu   No gaps on the podium
   Dense ranking

   The chess club ordered engraved place cards. Tied players get the same inscription, and the next
   distinct place must still have a card.

   Rank scores from highest to lowest within each league. Equal scores share a place and the next
   distinct score takes the next integer.
   Keep ids with missing scores and leave their place missing.

   Output work.sl_result   id (number), place (number) */

/* Read first   Jonas V. Bilenas (2010)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 3   https://saslexicon.org/NESUG/2010/sa12.pdf#page=3
   A ranking policy determines what the contestant immediately behind a tie receives.
   After two first places, should the next distinct score be second or third? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id league :$4. score;
  DATALINES;
1 A 8
2 A 9
3 A 9
4 A .
5 B 3
6 B 5
7 B 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | place
   1 | 2
   2 | 1
   3 | 1
   4 | .
   5 | 2
   6 | 1
   7 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_feed in Libraries and compare the rows with the
   expected table. Inspect the SAS log for warnings. A PROC statement cannot be stepped
   through with the DATA step debugger.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND MISSING(place)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 2) */
