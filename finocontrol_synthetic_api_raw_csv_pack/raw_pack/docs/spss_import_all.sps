* FINOCONTROL synthetic pack - SPSS import starter.
SET UNICODE=ON.

GET DATA
  /TYPE=TXT
  /FILE='clean_pack/core_csv_pack/learners.csv'
  /DELCASE=LINE
  /DELIMITERS=","
  /QUALIFIER='"'
  /ARRANGEMENT=DELIMITED
  /FIRSTCASE=2
  /VARIABLES=
    learner_id A16
    segment A1
    age F8.0
    gender A2
    is_disabled F8.0
    country A2
    created_at A32.
EXECUTE.

* Example user-missing coding.
MISSING VALUES age (97,98,99).
MISSING VALUES is_disabled (97,98,99).