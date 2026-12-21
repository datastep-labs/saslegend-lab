/* Q1159   4 kyu   Replay the requested range
   Sequential ranges with bounded direct reads

   A sports editor has a list of clips to replay. Two highlights overlap and some requests reach
   beyond the recording, but the original requests must stay in order.

   Each request in work.sl_clips names two inclusive positions lo and hi in work.sl_video. All
   endpoints are integers. Read the requests sequentially and use a second SET with POINT= to fetch
   the frames.
   Keep only positions that fall between 1 and NOBS, the number of frames. A reversed range
   contributes no rows. A frame shared by two requests appears for both.
   Return clip, source_row and frame. Never read beyond the table.

   Output work.sl_result   clip (text), source_row (number), frame (text) */

/* Read first   Joshua M. Horstman (2024)
   Advanced DATA Step Look-Back and Look-Ahead Techniques
   PDF page 4   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-199.pdf#page=4
   Look at how the code revisits only the observations belonging to a selected range. Trace the
   first and last positions.
   How do you narrow a request that starts before the first stored frame? */

/* Prepared inputs */
DATA work.sl_clips;
  INPUT clip :$1. lo hi;
  DATALINES;
A 0 2
B 2 4
C 4 9
D 3 2
;
RUN;

DATA work.sl_video;
  INPUT frame :$2.;
  DATALINES;
F7
F2
F5
F1
F9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   clip | source_row | frame
   A | 1 | F7
   A | 2 | F2
   B | 2 | F2
   B | 3 | F5
   B | 4 | F1
   C | 4 | F1
   C | 5 | F9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many frames belong to clip C after limiting the range?
   Trace the requested observation number before each direct read. Verify that an
   inverted interval writes nothing and that the same frame can occur in two clips.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (clip CHAR(1), source_row num, frame CHAR(2));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=clip = 'A' AND source_row = 1 AND frame = 'F7') */
/* @assert row_count(work.sl_result, equals=1, where=clip = 'A' AND source_row = 2 AND frame = 'F2') */
/* @assert row_count(work.sl_result, equals=1, where=clip = 'B' AND source_row = 2 AND frame = 'F2') */
/* @assert row_count(work.sl_result, equals=1, where=clip = 'B' AND source_row = 3 AND frame = 'F5') */
/* @assert row_count(work.sl_result, equals=1, where=clip = 'B' AND source_row = 4 AND frame = 'F1') */
/* @assert row_count(work.sl_result, equals=1, where=clip = 'C' AND source_row = 4 AND frame = 'F1') */
/* @assert row_count(work.sl_result, equals=1, where=clip = 'C' AND source_row = 5 AND frame = 'F9') */
