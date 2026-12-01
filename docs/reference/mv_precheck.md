# Missing Values Required Pre-checks

This function runs a workflow of the minimum number of checks required
for a user to run missing_value_check; the checks include `field_check`
and `pkg_field_check`.

## Usage

``` r
mv_precheck(dict, data)
```

## Arguments

- dict:

  Data dictionary.

- data:

  Data set.

## Value

Tibble containing the following information for each check: (1) Time
(time stamp); (2) Name (name of the function); (3) Status
(Passed/Failed); (4) Message (A copy of the message the function printed
out); (5) Information (More detailed information about the potential
errors identified).

## Examples

``` r
data(ExampleB)
mv_precheck(DD.dict.B, DS.data.B)
#> # A tibble: 3 × 5
#>   Time                Function        Status Message                 Information
#>   <dttm>              <chr>           <chr>  <chr>                   <named lis>
#> 1 2026-12-01 18:38:35 field_check     Passed Passed: required field… <lgl [4]>  
#> 2 2026-12-01 18:38:35 pkg_field_check Passed Passed: package-level … <lgl [3]>  
#> 3 2026-12-01 18:38:35 name_check      Passed Passed: the variable n… <chr [1]>  
```
