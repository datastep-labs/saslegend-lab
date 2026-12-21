/* Q51   7 kyu   Mirror cabinet
   Character functions

   A lock maker designed a cabinet whose key is read in a mirror. The metal letters face backward,
   but a tiny digital display shows the digits normally.

   Each entry has four letters followed by two digits. Reverse the letters only. Return the new key
   as reflected, keeping the digits in their original order.

   Output work.sl_result   id (number), reflected (text) */

/* Read first   Ron Cody (2007)
   An Introduction to SAS Character Functions
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/217-2007.pdf#page=5
   Mark each part of the identifier by its starting position and length. A substring can be
   transformed separately from the rest of the key.
   Which positions in the original key belong to the part that must stay unchanged? */

/* Prepared inputs */
DATA work.sl_keys;
  INPUT id entry :$6.;
  DATALINES;
1 MINT07
2 LOOP10
3 NOON01
4 PLAY99
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | reflected
   1 | TNIM07
   2 | POOL10
   3 | NOON01
   4 | YALP99
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_keys?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   entry as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=id reflected);
  SET work.sl_keys;
  LENGTH reflected $6;
  CALL MISSING(reflected);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND reflected = 'TNIM07') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND reflected = 'POOL10') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND reflected = 'NOON01') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND reflected = 'YALP99') */
