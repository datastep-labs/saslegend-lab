/* Q1215   3 kyu   A place on the cooling rack
   Three products and a shared bottleneck

   A café wants bread and buns for breakfast. Then a wedding party asks Ada for cakes. The cakes
   earn more per tray, but take up most of a shelf while they cool.

   Work.sl_bake lists the flour in kg, oven minutes, rack slots and earnings in euros per tray of
   each product. Work.sl_room gives the total limits and a setup fee paid once if any cakes are
   made.
   Bake at least two bread and two bun trays. All counts are whole and nonnegative. Maximize
   earnings after setup while meeting all three limits. Break ties by fewer cakes, then fewer buns.
   Return bread, buns, cakes and profit.

   Output work.sl_result   bread (number), buns (number), cakes (number), profit (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 10.3. The case and data are original to SASLegend. */

/* Read first   Suchitra Injati and George Fernandez (2002)
   Optimizing Production Planning Using SAS
   PDF page 3   https://www.wuss.org/proceedings/2002/wuss2002.026.st.pdf#page=3
   Several projects draw on the same limited resources. Look for the conflict between simultaneous
   requests.
   What would a larger rack be worth if the oven and flour stayed the same? */

/* Prepared inputs */
DATA work.sl_bake;
  INPUT product :$6. kg minutes slots earn;
  DATALINES;
Bread 3 10 1 12
Buns 2 15 2 14
Cakes 4 25 3 32
;
RUN;

DATA work.sl_room;
  INPUT flour oven rack setup;
  DATALINES;
32 165 17 10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   bread | buns | cakes | profit
   4 | 2 | 3 | 162
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many rack slots are already promised to the café’s minimum order?
   Run the program and open WORK.SL_RESULT in Libraries. Test whether a cake would still
   fit if you checked only time and flour. Then check the cooling rack.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (bread num, buns num, cakes num, profit num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=bread = 4 AND buns = 2 AND cakes = 3 AND profit = 162) */
