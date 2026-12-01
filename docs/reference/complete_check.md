# Complete Check

This function runs a full workflow check including `field_check`,
`pkg_field_check`, `dimension_check`, `name_check`, `id_check`,
`duplicated_id_check`, `row_check`, `NA_check`, `type_check`,
`values_check`, `integer_check`, `decimal_check`, `misc_format_check`,
`description_check`, `minmax_check`, `ascii_check`, and
`missing_value_check`.

## Usage

``` r
complete_check(
  DD_dict,
  DS_data,
  non.NA.missing.codes = NA,
  reorder.dict = FALSE,
  name.correct = FALSE
)
```

## Arguments

- DD_dict:

  Data dictionary.

- DS_data:

  Data set.

- non.NA.missing.codes:

  A user-defined vector of encoded, numerical (i.e., non-NA) missing
  value codes (e.g., -9999).

- reorder.dict:

  When TRUE, and only if the names between the data and data dictionary
  match perfectly but are in the wrong order, the function will reorder
  the rows of the dictionary to match the columns of the data; note
  please use with caution: we recommend first running the function with
  the default set to FALSE to understand potential errors.

- name.correct:

  When TRUE, if name mismatches are identified, the function will rename
  the variable names in the data set to match the data dictionary; note
  please use with caution: we recommend first running the function with
  the default set to FALSE to identify order/dimension mismatches (vs.
  name mismatches).

## Value

Tibble containing the following information for each check: (1) Time
(time stamp); (2) Name (name of the function); (3) Status
(Passed/Failed/Warning); (4) Message (A copy of the message the function
printed out); (5) Information (More detailed information about the
potential errors identified).

## See also

[`check_report`](https://lwheinsberg.github.io/dbGaPCheckup/reference/check_report.md)

## Examples

``` r
# Example 1
# Note in this example, the missing value codes are not defined,
# so the last check ('missing_value_check') doesn't know to
# to check for encoded values
data(ExampleB)
complete_check(DD.dict.B, DS.data.B)
#> # A tibble: 17 × 5
#>    Time                Function            Status Message           Information 
#>    <dttm>              <chr>               <chr>  <chr>             <named list>
#>  1 2026-12-01 18:38:29 field_check         Passed Passed: required… <lgl [4]>   
#>  2 2026-12-01 18:38:29 pkg_field_check     Passed Passed: package-… <lgl [3]>   
#>  3 2026-12-01 18:38:29 dimension_check     Passed Passed: the vari… <int [2]>   
#>  4 2026-12-01 18:38:29 name_check          Passed Passed: the vari… <chr [1]>   
#>  5 2026-12-01 18:38:29 id_check            Passed Passed: all ID v… <tibble>    
#>  6 2026-12-01 18:38:29 duplicated_id_check Passed Passed: no dupli… <tibble>    
#>  7 2026-12-01 18:38:29 row_check           Passed Passed: no blank… <named list>
#>  8 2026-12-01 18:38:29 NA_check            Passed Passed: no NA va… <chr [1]>   
#>  9 2026-12-01 18:38:29 type_check          Passed Passed: all TYPE… <chr [3]>   
#> 10 2026-12-01 18:38:29 values_check        Passed Passed: all five… <df [5 × 3]>
#> 11 2026-12-01 18:38:29 integer_check       Passed Passed: all vari… <chr [0]>   
#> 12 2026-12-01 18:38:29 decimal_check       Passed Passed: all vari… <chr [1]>   
#> 13 2026-12-01 18:38:29 misc_format_check   Passed Passed: no check… <tibble>    
#> 14 2026-12-01 18:38:29 description_check   Passed Passed: unique d… <chr [1]>   
#> 15 2026-12-01 18:38:29 minmax_check        Passed Passed: when pro… <tibble>    
#> 16 2026-12-01 18:38:29 ascii_check         Passed Passed: no non-A… <tibble>    
#> 17 2026-12-01 18:38:29 missing_value_check Passed Passed: all miss… <df [0 × 4]>
# Rerun check after defining missing value codes
complete_check(DD.dict.B, DS.data.B, non.NA.missing.codes=c(-9999, -4444))
#> # A tibble: 17 × 5
#>    Time                Function            Status Message           Information 
#>    <dttm>              <chr>               <chr>  <chr>             <named list>
#>  1 2026-12-01 18:38:29 field_check         Passed Passed: required… <lgl [4]>   
#>  2 2026-12-01 18:38:29 pkg_field_check     Passed Passed: package-… <lgl [3]>   
#>  3 2026-12-01 18:38:29 dimension_check     Passed Passed: the vari… <int [2]>   
#>  4 2026-12-01 18:38:29 name_check          Passed Passed: the vari… <chr [1]>   
#>  5 2026-12-01 18:38:29 id_check            Passed Passed: all ID v… <tibble>    
#>  6 2026-12-01 18:38:29 duplicated_id_check Passed Passed: no dupli… <tibble>    
#>  7 2026-12-01 18:38:29 row_check           Passed Passed: no blank… <named list>
#>  8 2026-12-01 18:38:29 NA_check            Passed Passed: no NA va… <chr [1]>   
#>  9 2026-12-01 18:38:29 type_check          Passed Passed: all TYPE… <chr [3]>   
#> 10 2026-12-01 18:38:29 values_check        Passed Passed: all five… <df [5 × 3]>
#> 11 2026-12-01 18:38:29 integer_check       Passed Passed: all vari… <chr [0]>   
#> 12 2026-12-01 18:38:29 decimal_check       Passed Passed: all vari… <chr [1]>   
#> 13 2026-12-01 18:38:29 misc_format_check   Passed Passed: no check… <tibble>    
#> 14 2026-12-01 18:38:29 description_check   Passed Passed: unique d… <chr [1]>   
#> 15 2026-12-01 18:38:29 minmax_check        Passed Passed: when pro… <tibble>    
#> 16 2026-12-01 18:38:29 ascii_check         Passed Passed: no non-A… <tibble>    
#> 17 2026-12-01 18:38:29 missing_value_check Failed ERROR: some vari… <df [1 × 4]>

# Example 2
data(ExampleA)
complete_check(DD.dict.A, DS.data.A, non.NA.missing.codes=c(-9999, -4444))
#> # A tibble: 17 × 5
#>    Time                Function            Status Message           Information 
#>    <dttm>              <chr>               <chr>  <chr>             <named list>
#>  1 2026-12-01 18:38:29 field_check         Passed Passed: required… <lgl [4]>   
#>  2 2026-12-01 18:38:29 pkg_field_check     Passed Passed: package-… <lgl [3]>   
#>  3 2026-12-01 18:38:29 dimension_check     Passed Passed: the vari… <int [2]>   
#>  4 2026-12-01 18:38:29 name_check          Passed Passed: the vari… <chr [1]>   
#>  5 2026-12-01 18:38:29 id_check            Passed Passed: all ID v… <tibble>    
#>  6 2026-12-01 18:38:29 duplicated_id_check Passed Passed: no dupli… <tibble>    
#>  7 2026-12-01 18:38:29 row_check           Passed Passed: no blank… <named list>
#>  8 2026-12-01 18:38:29 NA_check            Passed Passed: no NA va… <chr [1]>   
#>  9 2026-12-01 18:38:29 type_check          Passed Passed: all TYPE… <chr [3]>   
#> 10 2026-12-01 18:38:29 values_check        Passed Passed: all five… <df [5 × 3]>
#> 11 2026-12-01 18:38:29 integer_check       Passed Passed: all vari… <chr [0]>   
#> 12 2026-12-01 18:38:29 decimal_check       Passed Passed: all vari… <chr [1]>   
#> 13 2026-12-01 18:38:29 misc_format_check   Passed Passed: no check… <tibble>    
#> 14 2026-12-01 18:38:29 description_check   Passed Passed: unique d… <chr [1]>   
#> 15 2026-12-01 18:38:29 minmax_check        Passed Passed: when pro… <tibble>    
#> 16 2026-12-01 18:38:29 ascii_check         Passed Passed: no non-A… <tibble>    
#> 17 2026-12-01 18:38:29 missing_value_check Passed Passed: all miss… <df [0 × 4]>

# Example 3
data(ExampleD)
results <- complete_check(DD.dict.D, DS.data.D, non.NA.missing.codes=c(-9999, -4444))  
# View output in greater detail
results$Message[2] # Recommend using add_missing_fields
#> [1] "ERROR: not all package-level required fields are present in the data dictionary. Consider using the add_missing_fields function to auto fill these fields."
results$Information$pkg_field_check.Info # We see that MIN, MAX, and TYPE are all missing
#>  TYPE   MIN   MAX 
#> FALSE FALSE FALSE 
# Use the add_missing_fields function to add in data
DD.dict.updated <- add_missing_fields(DD.dict.D, DS.data.D)
#> $Message
#> [1] "CORRECTED ERROR: not all required fields were present in the data dictionary. The missing fields (listed below) have now been added! TYPE was inferred from the data, and any missing MIN, MAX, UNITS, or VALUES fields have been added as empty fields."
#> 
#> $Missing
#> [1] "TYPE" "MIN"  "MAX" 
#> 
# Be sure to call in the new version of the dictionary (DD.dict.updated)
complete_check(DD.dict.updated, DS.data.D)
#> # A tibble: 17 × 5
#>    Time                Function            Status Message           Information 
#>    <dttm>              <chr>               <chr>  <chr>             <named list>
#>  1 2026-12-01 18:38:29 field_check         Passed Passed: required… <lgl [4]>   
#>  2 2026-12-01 18:38:29 pkg_field_check     Passed Passed: package-… <lgl [3]>   
#>  3 2026-12-01 18:38:29 dimension_check     Passed Passed: the vari… <int [2]>   
#>  4 2026-12-01 18:38:29 name_check          Passed Passed: the vari… <chr [1]>   
#>  5 2026-12-01 18:38:29 id_check            Passed Passed: all ID v… <tibble>    
#>  6 2026-12-01 18:38:29 duplicated_id_check Passed Passed: no dupli… <tibble>    
#>  7 2026-12-01 18:38:29 row_check           Passed Passed: no blank… <named list>
#>  8 2026-12-01 18:38:29 NA_check            Passed Passed: no NA va… <chr [1]>   
#>  9 2026-12-01 18:38:29 type_check          Passed Passed: all TYPE… <chr [3]>   
#> 10 2026-12-01 18:38:29 values_check        Passed Passed: all five… <df [5 × 3]>
#> 11 2026-12-01 18:38:29 integer_check       Passed Passed: all vari… <chr [0]>   
#> 12 2026-12-01 18:38:29 decimal_check       Passed Passed: all vari… <chr [1]>   
#> 13 2026-12-01 18:38:29 misc_format_check   Passed Passed: no check… <tibble>    
#> 14 2026-12-01 18:38:29 description_check   Failed ERROR: missing a… <tibble>    
#> 15 2026-12-01 18:38:29 minmax_check        Passed Passed: when pro… <tibble>    
#> 16 2026-12-01 18:38:29 ascii_check         Passed Passed: no non-A… <tibble>    
#> 17 2026-12-01 18:38:29 missing_value_check Passed Passed: all miss… <df [0 × 4]>
```
