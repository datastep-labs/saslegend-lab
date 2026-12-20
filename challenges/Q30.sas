/* Q30   4 kyu   The disappearing parameter
   Nested macro scope

   The outer label is Final. The inner helper must produce Draft without changing the outer label. Keep both result tables.

   Write both macro bodies. Have publish call preview.
   work.sl_preview   id, label_text
   work.sl_result   id, label_text
   Choose Test or Attempt in SASLegend. */

/* Read first   Ian Whitlock (2007)
   Macro Bugs: How to Create, Avoid, and Destroy Them
   PDF page 10   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/238-2007.pdf#page=10
   Which macro should own each symbol? */

/* Prepared inputs */
DATA work.sl_documents;
  INPUT id;
  DATALINES;
7
9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_preview sl_result;
QUIT;

/* Expected output
   work.sl_preview
   id | label_text
   7 | Draft
   9 | Draft
   work.sl_result
   id | label_text
   7 | Final
   9 | Final
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Who owns the phase variable?
   Debug publish and break on the first statement after preview returns. Inspect PHASE
   in the caller. Did the nested macro change it?
*/
/* Your program */
%MACRO preview();
  /* Your code here */
%MEND preview;
%MACRO publish(phase=Final);
  /* Your code here */
%MEND publish;

/* Test runner */
%publish()

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_preview)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_preview (id num, label_text CHAR(64));
  QUIT;
%END;
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, label_text CHAR(64));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_preview, equals=2) */
/* @assert row_count(work.sl_preview, equals=1, where=id = 7 AND label_text = 'Draft') */
/* @assert row_count(work.sl_preview, equals=1, where=id = 9 AND label_text = 'Draft') */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND label_text = 'Final') */
/* @assert row_count(work.sl_result, equals=1, where=id = 9 AND label_text = 'Final') */
