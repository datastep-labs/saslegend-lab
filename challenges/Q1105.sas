/* Q1105   5 kyu   The unmatched tokens
   Multiset subtraction with EXCEPT ALL

   The fairground reuses the same stamp on several tokens. When a rider hands one in, the cashier
   needs to know how many copies remain outstanding.

   Use a PROC SQL set operator to reconcile work.sl_tokens against work.sl_spent. Each spent token
   cancels one issued token of the same kind.
   Return one kind row per unspent token. Surplus spending cannot create negative rows or reduce
   another kind. Preserve remaining duplicates.

   Output work.sl_result   kind (text) */

/* Read first   Howard Schreier (2006)
   SQL Set Operators: So Handy Venn You Need Them
   PDF page 14   https://support.sas.com/resources/papers/proceedings/proceedings/sugi31/242-31.pdf#page=14
   Compare EXCEPT with EXCEPT ALL. Trace a value that has more copies on the left than on the right,
   then reverse the inputs.
   If the left input has three copies and the right has one, how many should remain? */

/* Prepared inputs */
DATA work.sl_tokens;
  INPUT kind :$1.;
  DATALINES;
A
A
A
B
C
C
D
;
RUN;

DATA work.sl_spent;
  INPUT kind :$1.;
  DATALINES;
A
B
B
C
E
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   kind
   A
   A
   C
   D
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many unspent A tokens remain?
   Run the program and open WORK.SL_RESULT in Libraries. Check the kind with excess
   spending and the kind appearing only on the spent side.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (kind CHAR(1));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=2, where=kind = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=kind = 'C') */
/* @assert row_count(work.sl_result, equals=1, where=kind = 'D') */
