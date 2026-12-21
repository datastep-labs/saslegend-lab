/* Q1224   5 kyu   Two shows, one stage
   Selecting compatible time intervals in SQL

   The market stage can host two visiting cooks today. Each has a fixed time slot and a sponsor
   willing to pay for the appearance.

   Choose exactly two different sessions from work.sl_show. Times are whole hours on one day. A
   session ending at an hour frees the stage immediately for a session beginning at that hour.
   Maximize the combined sponsor fees. Return first_show and second_show in performance order, plus
   fees. On a tie prefer the smaller first id, then smaller second id.

   Output work.sl_result   first_show (number), second_show (number), fees (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.7. The case and data are original to SASLegend. */

/* Read first   Barry E. King and Terri Friel (2008)
   Scheduling College Classes Using Operations Research Techniques
   PDF page 2   https://saslexicon.org/MWSUG/2008/MWSUG-2008-A03.pdf#page=2
   The scheduling rules separate fixed commitments from assignments that are still open.
   How does fixing the times in advance affect which combinations you can offer? */

/* Prepared inputs */
DATA work.sl_show;
  INPUT id start finish fee;
  DATALINES;
1 9 11 75
2 10 13 110
3 11 14 90
4 13 14 60
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   first_show | second_show | fees
   2 | 4 | 170
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Can show 3 begin as soon as show 1 ends?
   Run the program and open WORK.SL_RESULT in Libraries. A pair of high fees must still
   have enough stage time to run both sessions in full.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (first_show num, second_show num, fees num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=first_show = 2 AND second_show = 4 AND fees = 170) */
