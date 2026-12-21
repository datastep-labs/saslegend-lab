/* Q1231   6 kyu   A shortcut through town
   A two-leg shortest path in SQL

   A road closure has cut the direct route from the harbor to the market gate. Rosa needs one
   transfer, and a few of the arrows on her map point the wrong way.

   Use the directed trips in work.sl_roads. Find a journey from H to G with exactly two legs through
   a single intermediate stop. A road can be used only from origin to dest. Minutes are travel
   times. Transfers take no extra time.
   Pick the fastest valid trip. Break ties with the alphabetically first transfer code. Return via
   and minutes.

   Output work.sl_result   via (text), minutes (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.5. The case and data are original to SASLegend. */

/* Read first   Robert C. Pratt (2015)
   Using the OPTMODEL Procedure in SAS/OR to Solve Complex Problems
   PDF page 3   https://support.sas.com/resources/papers/proceedings15/SAS1502-2015.pdf#page=3
   Pratt converts a map into a graph. Identify what the nodes and links represent.
   What would go wrong if the link from one place to another worked in only one direction? */

/* Prepared inputs */
DATA work.sl_roads;
  INPUT origin :$1. dest :$1. minutes;
  DATALINES;
H P 4
H F 6
H R 2
P G 7
F G 3
G R 1
R G 12
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   via | minutes
   F | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which time belongs to the leg from R to G?
   Run the program and open WORK.SL_RESULT in Libraries. Verify that your answer never
   travels backward along an arrow to save time.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (via CHAR(1), minutes num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=via = 'F' AND minutes = 9) */
