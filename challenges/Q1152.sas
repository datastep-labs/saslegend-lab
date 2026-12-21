/* Q1152   6 kyu   The return journey
   Reverse traversal by observation number

   A supply boat is going home along the same island chain. The captain has an outward manifest and
   needs a return itinerary.

   Use NOBS= and POINT= to visit every row of work.sl_ports in reverse physical order. Do not sort
   the port names.
   Return port and step_no, starting with 1 at the last input row. Keep repeated ports. Use a finite
   loop, OUTPUT each stop and end the DATA step with STOP.

   Output work.sl_result   port (text), step_no (number) */

/* Read first   Jack E. Fuller (1999)
   Programming Idioms Using the SET Statement
   PDF page 3   https://support.sas.com/resources/papers/proceedings/proceedings/sugi24/Posters/p235-24.pdf#page=3
   Read Fuller’s reverse traversal and the discussion of when SAS knows the observation count.
   Follow the counter through the final output.
   Which counter moves backward and which one moves forward? */

/* Prepared inputs */
DATA work.sl_ports;
  INPUT port :$5.;
  DATALINES;
Elm
Bay
Elm
Cove
Ash
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   port | step_no
   Ash | 1
   Cove | 2
   Elm | 3
   Bay | 4
   Elm | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which position on the return journey belongs to Bay?
   Trace the requested observation number before each direct read. Check that both
   visits to Elm survive with distinct step numbers and that the loop stops.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (port CHAR(5), step_no num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'Ash' AND step_no = 1) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'Cove' AND step_no = 2) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'Elm' AND step_no = 3) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'Bay' AND step_no = 4) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'Elm' AND step_no = 5) */
