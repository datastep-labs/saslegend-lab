/* Q816   5 kyu   Fill the minimum convoy
   Many-to-one merge · parcel batches

   An escort is booked for a minimum number of trucks at each depot. Show the spare places on the
   permit for every underfilled departure.

   Set value to the fewest trucks needed to carry boxes, given each truck’s capacity. A partial load
   needs a truck. An empty shipment needs none.
   Find the target for each row’s crew in work.sl_rules. Set shortfall to the extra amount needed to
   reach that target.
   Use zero if the target is already reached. Return id and shortfall for every record.

   Output work.sl_result   id (number), shortfall (number) */

/* Related reading   Arthur L. Carpenter (2015)
   DATA Step Merging Techniques: From Basic to Innovative
   PDF page 2   https://www.wuss.org/proceedings/2015/wuss2015.087.at.pdf#page=2
   Draw the two input columns side by side for a single key. Decide what to keep when only one table
   contributes a row.
   How many detail records can use the same matching rule? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. boxes capacity;
  DATALINES;
1 A 24 3
2 A 12 2
3 A 0 4
4 A 7 2
5 B 16 3
6 B 31 4
7 B 20 5
8 B 1 6
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 6
B 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | shortfall
   1 | 0
   2 | 0
   3 | 6
   4 | 2
   5 | 1
   6 | 0
   7 | 3
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch boxes=16,
   capacity=3. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, shortfall num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND shortfall = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND shortfall = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND shortfall = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND shortfall = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND shortfall = 6) */
