/* Q1161   6 kyu   A template without its rows
   Compile-time attributes with IF 0 THEN SET

   The label maker came with a sample file. Its field widths are perfect, but its fictitious
   customers should never appear on today’s print run.

   The tag column in work.sl_template defines the required text length. Use a SET statement that
   supplies its attributes at compile time but never reads its example row. Let work.sl_names
   provide every actual record.
   Return id, tag (prefix and code joined with an underscore) and width (the declared length of tag
   in bytes). Take the width from the template, even when every actual tag is shorter.

   Output work.sl_result   id (number), tag (text), width (number) */

/* Read first   Jack E. Fuller (1999)
   Programming Idioms Using the SET Statement
   PDF page 2   https://support.sas.com/resources/papers/proceedings/proceedings/sugi24/Posters/p235-24.pdf#page=2
   Follow the variables brought in by SET and see how their values persist when the statement does
   not run again.
   Which parts of a SAS table can the compiler see before it reads any values? */

/* Prepared inputs */
DATA work.sl_template;
  INPUT tag :$9.;
  DATALINES;
EXAMPLE
;
RUN;

DATA work.sl_names;
  INPUT id prefix :$3. code :$3.;
  DATALINES;
1 NE 12
2 W B
3 NEW 014
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | tag | width
   1 | NE_12 | 9
   2 | W_B | 9
   3 | NEW_014 | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What width should be reported beside W_B?
   Pause after a read. Confirm that EXAMPLE does not appear and the three tags all
   report the same width.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, tag CHAR(9), width num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND tag = 'NE_12' AND width = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND tag = 'W_B' AND width = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND tag = 'NEW_014' AND width = 9) */
