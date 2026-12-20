OPTIONS NOCENTER;

DATA work.flagged;
  SET sashelp.class;
  bmi = weight / height**2 * 703;
  %pry(when=age > 14)
  flag = IFC(bmi > 20, "Y", "N");
  bmi = ROUND(bmi, 0.1);
RUN;

PROC PRINT DATA=work.flagged(WHERE=(age > 14));
  VAR name age bmi flag;
RUN;
