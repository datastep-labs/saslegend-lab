/* Q1030   5 kyu   The mixed case roster
   Case-insensitive order with a tie policy

   Two volunteers took turns at the registration desk. One typed with Caps Lock on, and now the
   prize list looks like two separate alphabets.

   Use PROC SORT to alphabetize the ASCII names in work.sl_roster without regard to case. For the
   same name, put the higher score first.
   Preserve arrival order if both name and score tie. Return id, the original name and a global
   position named pos starting at 1.

   Output work.sl_result   id (number), name (text), pos (number) */

/* Read first   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 7   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=7
   Compare the original text to the comparison key. Notice how to sort without permanently changing
   the original spelling.
   Which field can you change for sorting while preserving the name for display? */

/* Prepared inputs */
DATA work.sl_roster;
  INPUT id name :$8. score;
  DATALINES;
1 zoe 5
2 Bo 6
3 amy 9
4 bo 8
5 Amy 9
6 ZOE 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | name | pos
   3 | amy | 1
   5 | Amy | 2
   4 | bo | 3
   2 | Bo | 4
   6 | ZOE | 5
   1 | zoe | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which record leads the two spellings of Amy?
   Run the program and open WORK.SL_RESULT in Libraries. The display column must still
   distinguish amy from Amy after all keys have been applied.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, name CHAR(8), pos num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND name = 'amy' AND pos = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND name = 'Amy' AND pos = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND name = 'bo' AND pos = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND name = 'Bo' AND pos = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND name = 'ZOE' AND pos = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND name = 'zoe' AND pos = 6) */
