%MACRO by_sex(ds=);
  %LOCAL i sex;
  %DO i = 1 %TO 2;
    %LET sex = %SCAN(F M, &i.);
    DATA work.class_&sex.;
      SET &ds.(WHERE=(sex = "&sex."));
    RUN;
    %pry(when=&sex. = M)
    %PUT Group &i. is &sex.;
  %END;
%MEND by_sex;

%by_sex(ds=sashelp.class)
