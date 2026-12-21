/* Q1058   7 kyu   The temperature envelope
   Multiple named statistics

   A shipment of chocolate is due at the depot. Before assigning it a room, the supervisor wants to
   see how far each cooling chamber swings.

   Use PROC MEANS to find the minimum, maximum and range of temp for each chamber in work.sl_chill.
   Ignore missing readings.
   Return chamber, coldest, warmest and span. The range is the difference between the two extremes.

   Output work.sl_result   chamber (text), coldest (number), warmest (number), span (number) */

/* Read first   Andrew H. Karp (2004)
   Steps to Success with PROC MEANS
   PDF page 9   https://support.sas.com/resources/papers/proceedings/proceedings/sugi29/240-29.pdf#page=9
   Find the OUTPUT statement. Trace how the statistic keywords connect to column names in the
   resulting data set.
   How far apart are two identical readings? */

/* Prepared inputs */
DATA work.sl_chill;
  INPUT chamber :$1. temp;
  DATALINES;
A -3
A 4
B 0
A .
B 0
C 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   chamber | coldest | warmest | span
   A | -3 | 4 | 7
   B | 0 | 0 | 0
   C | 5 | 5 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the span at chamber A?
   Run the program and open WORK.SL_RESULT in Libraries. A chamber with a single known
   temperature should have a span of zero.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (chamber CHAR(1), coldest num, warmest num, span num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=chamber = 'A' AND coldest = -3 AND warmest = 4 AND span = 7) */
/* @assert row_count(work.sl_result, equals=1, where=chamber = 'B' AND coldest = 0 AND warmest = 0 AND span = 0) */
/* @assert row_count(work.sl_result, equals=1, where=chamber = 'C' AND coldest = 5 AND warmest = 5 AND span = 0) */
