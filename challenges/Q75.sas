/* Q75   3 kyu   Two channels per tower
   Mixed-type transposition

   A tower engineer has a clipboard with room for one line per tower. The radio sends a power
   reading and a mode separately for each channel.

   Create one row per tower. Put each channel’s numeric power and character mode into the columns
   numbered 1 or 2 for that channel.
   Towers are grouped, but channel order can vary. Leave absent powers missing and absent modes
   blank. Preserve measured zero.

   Output work.sl_result   tower (text), power1 (number), power2 (number), mode1 (text), mode2
   (text) */

/* Read first   Arthur S. Tabachneck, Xia Ke Shan, Robert Virgile, and Joe Whitehurst (2013)
   A Better Way to Flip (Transpose) a SAS Dataset
   PDF page 14   https://saslexicon.org/MWSUG/2013/MWSUG-2013-BB07.pdf#page=14
   A pivot can preserve measurements and labels together if each value has a stable slot. Empty
   slots must belong to the current group.
   What would tower B inherit if the previous tower’s slots were left in memory? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT tower :$4. channel power mode :$4.;
  DATALINES;
A 2 7 FM
A 1 4 AM
B 2 0 AM
C 1 5 FM
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   tower | power1 | power2 | mode1 | mode2
   A | 4 | 7 | AM | FM
   B | . | 0 | (blank) | AM
   C | 5 | . | FM | (blank)
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_feed in Libraries and compare the rows with the
   expected table. Inspect the SAS log for warnings. A PROC statement cannot be stepped
   through with the DATA step debugger.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (tower CHAR(40), power1 num, power2 num, mode1 CHAR(40), mode2 CHAR(40));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=tower = 'A' AND power1 = 4 AND power2 = 7 AND mode1 = 'AM' AND mode2 = 'FM') */
/* @assert row_count(work.sl_result, equals=1, where=tower = 'B' AND MISSING(power1) AND power2 = 0 AND MISSING(mode1) AND mode2 = 'AM') */
/* @assert row_count(work.sl_result, equals=1, where=tower = 'C' AND power1 = 5 AND MISSING(power2) AND mode1 = 'FM' AND MISSING(mode2)) */
