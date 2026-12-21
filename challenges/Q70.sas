/* Q70   3 kyu   Festival passes
   Counting the union of intervals

   A festival fan bought two passes for overlapping weekends. The organizer wants to count how many
   different days that fan can enter.

   Count distinct covered days for each fan across all their passes. Both lo and hi count. Passes
   can overlap, repeat or sit inside one another.
   Report the number of covered days and the number of uninterrupted runs. Adjacent covered days
   belong to one run.

   Output work.sl_result   fan (text), days (number), runs (number) */

/* Read first   Noory Kim (2019)
   Making the Days Count: Counting Distinct Days in Overlapping or Disjoint Date Intervals
   PDF page 4   https://pharmasug.org/proceedings/2019/BP/PharmaSUG-2019-BP-219.pdf#page=4
   Overlapping intervals count a day more than once. A short interval nested inside a long one must
   never shrink the coverage already established.
   Does a pass inside days 1 through 8 change the end of coverage? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT fan :$4. lo hi;
  DATALINES;
A 7 10
B 2 2
A 3 4
A 1 8
B 4 5
B 4 5
A 11 11
B 8 8
B 6 6
C 4 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   fan | days | runs
   A | 11 | 1
   B | 5 | 3
   C | 1 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch fan, lo,
   hi as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (fan CHAR(40), days num, runs num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=fan = 'A' AND days = 11 AND runs = 1) */
/* @assert row_count(work.sl_result, equals=1, where=fan = 'B' AND days = 5 AND runs = 3) */
/* @assert row_count(work.sl_result, equals=1, where=fan = 'C' AND days = 1 AND runs = 1) */
