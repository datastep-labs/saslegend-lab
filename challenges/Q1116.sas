/* Q1116   6 kyu   The mentor directory
   Self join across different key names

   The club has misplaced its mentor directory. The surviving membership file gives names and
   numbers, with a second number pointing to another member.

   Use a PROC SQL self join on work.sl_club to find each member with a mentor who is also listed.
   Mentor holds another member’s id.
   Return member and guide as names, using the mentor’s name for guide. Skip missing or unknown
   mentors.

   Output work.sl_result   member (text), guide (text) */

/* Read first   Zizhong Fan (2004)
   Subsetting SAS Data Set by Using PROC SQL Self-join with Compound Key
   PDF page 2   https://support.sas.com/resources/papers/proceedings/proceedings/sugi29/065-29.pdf#page=2
   Track the two aliases for the same table. Notice that the fields on opposite sides of a
   relationship may have different names.
   How can the same input supply a name for each side of the relationship? */

/* Prepared inputs */
DATA work.sl_club;
  INPUT id name :$5. mentor;
  DATALINES;
1 Noor .
2 Milo 1
3 Jin 1
4 Lila 3
5 Ari 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   member | guide
   Milo | Noor
   Jin | Noor
   Lila | Jin
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which name is the guide for Lila?
   Run the program and open WORK.SL_RESULT in Libraries. A mentor can guide two members.
   Do not lose one of their records.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (member CHAR(5), guide CHAR(5));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=member = 'Milo' AND guide = 'Noor') */
/* @assert row_count(work.sl_result, equals=1, where=member = 'Jin' AND guide = 'Noor') */
/* @assert row_count(work.sl_result, equals=1, where=member = 'Lila' AND guide = 'Jin') */
