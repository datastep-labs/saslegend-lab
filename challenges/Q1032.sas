/* Q1032   7 kyu   Double exposure
   Exact duplicates and composite keys

   The wildlife camera sends a frame again when it loses contact. The ranger worries that deleting
   every repeat timestamp will erase a real sighting.

   The camera in work.sl_frames sometimes sends the same event twice. Use PROC SORT to keep one copy
   of each unique combination of camera, tick and shade.
   Return all three columns. Two different shades at the same tick are separate events.

   Output work.sl_result   camera (text), tick (number), shade (text) */

/* Read first   Britta Kelsey (2005)
   The Mystery of the PROC SORT Options NODUPRECS and NODUPKEY Revealed
   PDF page 4   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/037-30.pdf#page=4
   Compare which observations survive when the key is only part of the row and when every field
   belongs to the key.
   Which column distinguishes the two frames recorded by A at tick 2? */

/* Prepared inputs */
DATA work.sl_frames;
  INPUT camera :$1. tick shade :$5.;
  DATALINES;
A 2 Blue
A 1 Red
B 1 Red
A 2 Gold
A 2 Blue
B 1 Red
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   camera | tick | shade
   A | 1 | Red
   A | 2 | Blue
   A | 2 | Gold
   B | 1 | Red
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many events remain for camera A?
   Run the program and open WORK.SL_RESULT in Libraries. Each record of a repeated shade
   must agree on camera and tick too.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (camera CHAR(1), tick num, shade CHAR(5));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=camera = 'A' AND tick = 1 AND shade = 'Red') */
/* @assert row_count(work.sl_result, equals=1, where=camera = 'A' AND tick = 2 AND shade = 'Blue') */
/* @assert row_count(work.sl_result, equals=1, where=camera = 'A' AND tick = 2 AND shade = 'Gold') */
/* @assert row_count(work.sl_result, equals=1, where=camera = 'B' AND tick = 1 AND shade = 'Red') */
