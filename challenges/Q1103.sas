/* Q1103   7 kyu   The shared stations
   INTERSECT on pairs

   The town is advertising rail connections to a bus service. A bus on Tuesday is little help to a
   passenger arriving by train on Monday.

   Use PROC SQL to find station and day combinations recorded in both work.sl_train and work.sl_bus.
   A shared station on different days is insufficient.
   Return station and day once for each common pair. Duplicate entries on either list represent the
   same pair.

   Output work.sl_result   station (text), day (number) */

/* Read first   Howard Schreier (2006)
   SQL Set Operators: So Handy Venn You Need Them
   PDF page 12   https://support.sas.com/resources/papers/proceedings/proceedings/sugi31/242-31.pdf#page=12
   Follow a value present in both inputs through INTERSECT. Check what happens when the same value
   occurs more than once.
   What constitutes one matching row for this intersection? */

/* Prepared inputs */
DATA work.sl_train;
  INPUT station :$1. day;
  DATALINES;
A 1
A 2
B 1
C 3
A 1
;
RUN;

DATA work.sl_bus;
  INPUT station :$1. day;
  DATALINES;
A 1
B 2
A 1
C 3
D 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   station | day
   A | 1
   C | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Does station B qualify on any day?
   Run the program and open WORK.SL_RESULT in Libraries. Station A occurs on two train
   days. Check which of those exact days also has a bus.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (station CHAR(1), day num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 1) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND day = 3) */
