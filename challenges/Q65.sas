/* Q65   4 kyu   The misprinted atlas
   Candidate blocking and edit distance

   A traveler asks for a town using a badly printed map. There’s an almost perfect spelling in
   another region, a long train ride in the wrong direction.

   For each search, consider only places in its region. Convert term and town to uppercase before
   calculating the default SAS COMPGED distance.
   Keep every candidate tied for the smallest distance, provided that distance is at most 100. Omit
   searches with no qualifying place.

   Output work.sl_result   id (number), place_id (number) */

/* Read first   S. Bianca Salas, Alexandra Varga, and Elizabeth Shuster (2018)
   Fun with Address Matching: Use of the COMPGED Function and the SQL Procedure
   PDF page 5   https://support.sas.com/resources/papers/proceedings18/2487-2018.pdf#page=5
   An approximate match needs a defensible candidate pool. A perfect spelling in the wrong region is
   still the wrong place.
   Which candidate should be excluded before you compare spelling? */

/* Prepared inputs */
DATA work.sl_search;
  INPUT id region :$2. term :$12.;
  DATALINES;
1 W LMIa
2 E roma
3 N ALFA
4 W XYZXYZ
5 S PARIS
;
RUN;

DATA work.sl_places;
  INPUT place_id region :$2. town :$12.;
  DATALINES;
10 W LIMA
11 E LMIA
12 E ROMA
13 E ROME
14 N ALFA
15 N alfa
16 W LAMPS
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | place_id
   1 | 10
   2 | 12
   3 | 15
   3 | 14
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_search?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   region, term as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, place_id num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND place_id = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND place_id = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place_id = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place_id = 15) */
