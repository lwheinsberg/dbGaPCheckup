# Values Pre-Check

This function runs a workflow of the minimum number of checks required
for a user to run values_check; the checks include `field_check`, and
`type_check`.

## Usage

``` r
values_precheck(dict)
```

## Arguments

- dict:

  Data dictionary.

## Value

Tibble containing the following information for each check: (1) Time
(time stamp); (2) Name (name of the function); (3) Status
(Passed/Failed); (4) Message (A copy of the message the function printed
out); (5) Information (More detailed information about the potential
errors identified).

## Examples

``` r
data(ExampleB)
values_precheck(DD.dict.B)
#> # A tibble: 2 × 5
#>   Time                Function    Status Message                     Information
#>   <dttm>              <chr>       <chr>  <chr>                       <named lis>
#> 1 2026-12-01 18:38:37 field_check Passed Passed: required fields VA… <lgl [4]>  
#> 2 2026-12-01 18:38:37 type_check  Passed Passed: all TYPE entries f… <chr [3]>  
```
