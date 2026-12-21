/* Q1127   6 kyu   Fastest connection
   Parallel character and numeric arrays

   The airport promises to recommend the fastest connection. A carrier changed its name, and the
   clerk must keep each flight delay beside the right airline.

   Each route in work.sl_links has three carriers c1 through c3 and three delays d1 through d3. Use
   parallel arrays to find the smallest known delay with a nonblank carrier.
   Return route, carrier and delay. Resolve a tie with the earliest slot. If none qualify, return a
   blank carrier and missing delay.

   Output work.sl_result   route (number), carrier (text), delay (number) */

/* Read first   Steve First and Teresa Schudrowitz (2005)
   Arrays Made Easy: An Introduction to Arrays and Array Processing
   PDF page 2   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/242-30.pdf#page=2
   Compare the positions in the two temperature arrays. The same index identifies a measurement and
   its converted value.
   Which detail must travel with the minimum value so you can identify its owner? */

/* Prepared inputs */
DATA work.sl_links;
  INPUT route c1 :$4. c2 :$4. c3 :$4. d1 d2 d3;
  DATALINES;
1 Blue Lime Rose 7 3 3
2 . Lake Tree 1 . 9
3 Moon . . . 2 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   route | carrier | delay
   1 | Lime | 3
   2 | Tree | 9
   3 | (blank) | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Who wins route 1 on a tie?
   Pause after a read. Check that route 2 ignores the smaller time with no associated
   carrier.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (route num, carrier CHAR(4), delay num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=route = 1 AND carrier = 'Lime' AND delay = 3) */
/* @assert row_count(work.sl_result, equals=1, where=route = 2 AND carrier = 'Tree' AND delay = 9) */
/* @assert row_count(work.sl_result, equals=1, where=route = 3 AND carrier = '' AND delay = .) */
