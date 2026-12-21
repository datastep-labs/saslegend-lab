/* Q1125   6 kyu   Find the first socket
   Sequential array search and early exit

   A technician needs a port for a visiting sound engineer. The patch bay has several identical
   sockets, and the shortest cable reaches the left side first.

   Use an array to scan socket1 through socket4 in work.sl_racks from left to right. Find the first
   position whose value matches the requested plug code.
   Return rack and position. Return zero when the plug is missing or never appears. Empty sockets
   cannot match.

   Output work.sl_result   rack (number), position (number) */

/* Read first   Paul M. Dorfman (2022)
   Array Searching Algorithms and Techniques
   PDF page 3   https://saslexicon.org/SESUG/2022/SESUG2022_Paper_191_Final_PDF.pdf#page=3
   Trace the sequential search on an unsorted array. Consider when you know that a key is absent.
   What makes it safe to end a search without visiting the remaining elements? */

/* Prepared inputs */
DATA work.sl_racks;
  INPUT rack plug :$2. socket1 :$2. socket2 :$2. socket3 :$2. socket4 :$2.;
  DATALINES;
1 C B C A C
2 A . B . D
3 . . B C D
4 D A B C D
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   rack | position
   1 | 2
   2 | 0
   3 | 0
   4 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Rack 1 has two C sockets. Which position does the search return?
   Pause after a read. Verify that rack 3 returns zero even though a blank socket is
   present.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (rack num, position num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=rack = 1 AND position = 2) */
/* @assert row_count(work.sl_result, equals=1, where=rack = 2 AND position = 0) */
/* @assert row_count(work.sl_result, equals=1, where=rack = 3 AND position = 0) */
/* @assert row_count(work.sl_result, equals=1, where=rack = 4 AND position = 4) */
