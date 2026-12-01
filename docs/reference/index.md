# Package index

## Primary Function

Primary function needed to run dbGaPCheckup.

- [`check_report()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/check_report.md)
  : Check Report

## Reporting and Awareness Functions

Reporting functions to generate textual and graphical reports of the
data.

- [`create_report()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/create_report.md)
  : Create Report
- [`create_awareness_report()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/create_awareness_report.md)
  : Create Awareness Report
- [`missingness_summary()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/missingness_summary.md)
  : Missingness Summary
- [`value_missing_table()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/value_missing_table.md)
  : Values Missing Table Awareness Function
- [`dictionary_search()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/dictionary_search.md)
  : Data Dictionary Search

## Quick Fix Functions

Functions that implement “quick fixes” when scalable errors are
identified.

- [`add_missing_fields()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/add_missing_fields.md)
  : Add Missing Fields
- [`name_correct()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/name_correct.md)
  : Name Correction Utility Function
- [`reorder_dictionary()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/reorder_dictionary.md)
  : Reorder Data Dictionary Utility Function
- [`reorder_data()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/reorder_data.md)
  : Reorder Data Set Utility Function
- [`id_first_data()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/id_first_data.md)
  : Relocate SUBJECT_ID to First Column of Data Set
- [`id_first_dict()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/id_first_dict.md)
  : Relocate SUBJECT_ID to First Column of Data Dictionary
- [`ascii_cleaner()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ascii_cleaner.md)
  : ASCII Cleaner

## Post-Cleaning Functions

Functions designed to be used on the clean data set and data dictionary.

- [`label_data()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/label_data.md)
  : Label the data

## Check Functions

dbGaPCheckup check functions (most of which are embeeded in
check_report).

- [`NA_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/NA_check.md)
  : Missing Value (NA) Check
- [`ascii_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ascii_check.md)
  : ASCII Character Check
- [`complete_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/complete_check.md)
  : Complete Check
- [`decimal_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/decimal_check.md)
  : Decimal Check
- [`description_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/description_check.md)
  : Description Check
- [`dimension_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/dimension_check.md)
  : Dimension Check
- [`duplicated_id_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/duplicated_id_check.md)
  : Duplicated ID Check
- [`field_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/field_check.md)
  : Field Check
- [`id_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/id_check.md)
  : ID Check
- [`int_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/int_check.md)
  : Integer Check Base Function
- [`integer_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/integer_check.md)
  : Integer Check
- [`minmax_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/minmax_check.md)
  : Minimum and Maximum Values Check
- [`misc_format_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/misc_format_check.md)
  : Miscellaneous Format Check
- [`missing_value_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/missing_value_check.md)
  : Missing Value Check
- [`name_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/name_check.md)
  : Name Check
- [`pkg_field_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/pkg_field_check.md)
  : Package Required Field Check
- [`row_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/row_check.md)
  : Row Check
- [`short_field_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/short_field_check.md)
  : Truncated Field Check
- [`type_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/type_check.md)
  : Type Check
- [`values_check()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/values_check.md)
  : Values Check

## Pre-check Functions

Pre-checks embedded in several dbGaPCheckup check functions.

- [`NA_precheck()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/NA_precheck.md)
  : Min Max Required Pre-checks
- [`mm_precheck()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/mm_precheck.md)
  : Min Max Required Pre-checks
- [`mv_precheck()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/mv_precheck.md)
  : Missing Values Required Pre-checks
- [`name_precheck()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/name_precheck.md)
  : Name Pre-checks
- [`short_precheck()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/short_precheck.md)
  : Truncated Pre-check
- [`super_short_precheck()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/super_short_precheck.md)
  : Very Truncated Pre-check
- [`values_precheck()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/values_precheck.md)
  : Values Pre-Check

## Misc Utility Functions

Miscellaneous utility functions.

- [`dat_function()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/dat_function.md)
  : Data Utility Function
- [`dat_function_selected()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/dat_function_selected.md)
  : Data Selected Utility Function
- [`eval_function()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/eval_function.md)
  : Evaluation Utility Function
- [`dup_values()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/dup_values.md)
  : Duplicate Values Function
- [`value_meaning_table()`](https://lwheinsberg.github.io/dbGaPCheckup/reference/value_meaning_table.md)
  : Value-Meaning Table

## Example Data Sets

Variety of example data sets for illustrating function utility.

- [`ExampleA`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleA.md)
  : ExampleA
- [`ExampleB`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleB.md)
  : ExampleB
- [`ExampleC`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleC.md)
  : ExampleC
- [`ExampleD`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleD.md)
  : ExampleD
- [`ExampleE`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleE.md)
  : ExampleE
- [`ExampleF`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleF.md)
  : ExampleF
- [`ExampleG`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleG.md)
  : ExampleG
- [`ExampleH`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleH.md)
  : ExampleH
- [`ExampleI`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleI.md)
  : ExampleI
- [`ExampleJ`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleJ.md)
  : ExampleJ
- [`ExampleK`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleK.md)
  : ExampleK
- [`ExampleL`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleL.md)
  : ExampleL
- [`ExampleM`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleM.md)
  : ExampleM
- [`ExampleN`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleN.md)
  : ExampleN
- [`ExampleO`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleO.md)
  : ExampleO
- [`ExampleP`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleP.md)
  : ExampleP
- [`ExampleQ`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleQ.md)
  : ExampleQ
- [`ExampleR`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleR.md)
  : ExampleR
- [`ExampleS`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleS.md)
  : ExampleS
- [`ExampleT`](https://lwheinsberg.github.io/dbGaPCheckup/reference/ExampleT.md)
  : ExampleT
- [`ExampleA`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.A.md)
  : DD.dict.A
- [`ExampleB`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.B.md)
  : DD.dict.B
- [`ExampleC`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.C.md)
  : DD.dict.C
- [`ExampleD`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.D.md)
  : DD.dict.D
- [`ExampleE`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.E.md)
  : DD.dict.E
- [`ExampleF`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.F.md)
  : DD.dict.F
- [`ExampleG`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.G.md)
  : DD.dict.G
- [`ExampleH`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.H.md)
  : DD.dict.H
- [`ExampleI`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.I.md)
  : DD.dict.I
- [`ExampleJ`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.J.md)
  : DD.dict.J
- [`ExampleK`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.K.md)
  : DD.dict.K
- [`ExampleL`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.L.md)
  : DD.dict.L
- [`ExampleM`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.M.md)
  : DD.dict.M
- [`ExampleN`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.N.md)
  : DD.dict.N
- [`ExampleQ`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.Q.md)
  : DD.dict.Q
- [`ExampleR`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.R.md)
  : DD.dict.R
- [`ExampleS`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.S.md)
  : DD.dict.S
- [`ExampleT`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DD.dict.T.md)
  : DD.dict.T
- [`ExampleA`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.A.md)
  : DS.data.A
- [`ExampleB`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.B.md)
  : DS.data.B
- [`ExampleC`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.C.md)
  : DS.data.C
- [`ExampleD`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.D.md)
  : DS.data.D
- [`ExampleE`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.E.md)
  : DS.data.E
- [`ExampleF`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.F.md)
  : DS.data.F
- [`ExampleG`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.G.md)
  : DS.data.G
- [`ExampleH`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.H.md)
  : DS.data.H
- [`ExampleI`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.I.md)
  : DS.data.I
- [`ExampleJ`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.J.md)
  : DS.data.J
- [`ExampleK`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.K.md)
  : DS.data.K
- [`ExampleL`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.L.md)
  : DS.data.L
- [`ExampleM`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.M.md)
  : DS.data.M
- [`ExampleN`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.N.md)
  : DS.data.N
- [`ExampleO`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.O.md)
  : DS.data.O
- [`ExampleP`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.P.md)
  : DS.data.P
- [`ExampleQ`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.Q.md)
  : DS.data.Q
- [`ExampleR`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.R.md)
  : DS.data.R
- [`ExampleS`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.S.md)
  : DS.data.S
- [`ExampleT`](https://lwheinsberg.github.io/dbGaPCheckup/reference/DS.data.T.md)
  : DS.data.T
