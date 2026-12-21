/* Q221   6 kyu   The first bad punch
   Row calculation · first anomaly

   A card reader stops on the first mark it cannot read. The repair log uses zero for a card that
   went straight through.

   Set value to the one-based position of the first character in tag that is neither an uppercase
   English letter nor a digit. Use zero for a valid tag.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2006)
   An Introduction to Perl Regular Expressions in SAS 9
   PDF page 8   https://support.sas.com/resources/papers/proceedings/proceedings/sugi31/110-31.pdf#page=8
   Test a candidate string with one extra character on each side. The position of a match matters
   when checking an entire field.
   Which regular expression describes a character outside a permitted set? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. tag :$32.;
  DATALINES;
1 A ABC12-
2 A aZ
3 A 1234567!
4 A A12
5 B AAAAAAA-
6 B ABCd
7 B ZZZ22_
8 B 123.
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 1
   3 | 8
   4 | 0
   5 | 8
   6 | 4
   7 | 6
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch tag=ABC12-.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 4) */
