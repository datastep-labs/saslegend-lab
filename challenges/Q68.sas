/* Q68   5 kyu   Patchwork profiles
   Sparse transactions with UPDATE

   The kiosk technician sends only the settings that changed. An empty field can mean leave it
   alone, while a genuine zero can turn a feature off.

   Apply edits in sequence within each kiosk. A missing value leaves that field unchanged. A
   supplied zero replaces the previous capacity.
   Report the latest zone and capacity for every kiosk, including one with no supplied values.

   Output work.sl_result   kiosk (text), zone (text), capacity (number) */

/* Read first   John Henry King (2013)
   Atypical Applications of the UPDATE Statement
   PDF page 3   https://pharmasug.org/proceedings/2013/BB/PharmaSUG-2013-BB10.pdf#page=3
   A transaction can change a single attribute while leaving the others intact. The newest row alone
   can lose earlier information.
   Which field did kiosk A change most recently, and which stayed untouched? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT kiosk :$4. seq zone :$8. capacity;
  DATALINES;
A 1 east 9
A 2 . 0
A 3 north .
B 1 . 6
B 2 west .
C 1 . .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   kiosk | zone | capacity
   A | north | 0
   B | west | 6
   C | (blank) | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch kiosk,
   seq, zone as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (kiosk CHAR(40), zone CHAR(40), capacity num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=kiosk = 'A' AND zone = 'north' AND capacity = 0) */
/* @assert row_count(work.sl_result, equals=1, where=kiosk = 'B' AND zone = 'west' AND capacity = 6) */
/* @assert row_count(work.sl_result, equals=1, where=kiosk = 'C' AND MISSING(zone) AND MISSING(capacity)) */
