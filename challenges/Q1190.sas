/* Q1190   4 kyu   Prove the labels survived
   Modifying descriptors and auditing the result

   An installer has confused cable codes with cable lengths. The foreman wants readable headings and
   evidence that the file itself carries them.

   Copy work.sl_cables into a temporary working table. With PROC DATASETS, give sku the label Cable
   and metres the label Length. Assign metres the numeric display format 6.1 and leave sku
   unformatted.
   Use PROC CONTENTS on the modified copy to return the actual descriptor values for each field.
   Return field in lowercase, caption (the label), bytes (storage length), width (format width) and
   decimals (format decimal places).
   Use zero for unassigned format widths and decimals. Do not edit the prepared input.

   Output work.sl_result   field (text), caption (text), bytes (number), width (number), decimals
   (number) */

/* Read first   Lisa M. Davis (2000)
   The Power of PROC DATASETS
   PDF page 4   https://saslexicon.org/SESUG/2000/p-303.pdf#page=4
   Trace the changes to variable names, labels and formats. Compare changing descriptor information
   with reading the stored values again.
   How does the displayed width of a numeric value differ from the length used to store it? */

/* Prepared inputs */
DATA work.sl_cables;
  INPUT sku :$5. metres;
  DATALINES;
A7 3.5
B4 11
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   field | caption | bytes | width | decimals
   sku | Cable | 5 | 0 | 0
   metres | Length | 8 | 6 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which number describes how many bytes store metres?
   Run the program and open WORK.SL_RESULT in Libraries. Check that both labels survive
   and only metres has nonzero format attributes.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (field CHAR(32), caption CHAR(6), bytes num, width num, decimals num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'sku' AND caption = 'Cable' AND bytes = 5 AND width = 0 AND decimals = 0) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'metres' AND caption = 'Length' AND bytes = 8 AND width = 6 AND decimals = 1) */
