# Add Missing Fields

This function adds the fields that this package needs but that may be
missing from a data dictionary: variable type (`TYPE`), minimum value
(`MIN`), and maximum value (`MAX`), as well as units (`UNITS`) and
encoded values (`VALUES`), which dbGaP allows to be omitted when they do
not apply.

## Usage

``` r
add_missing_fields(DD.dict, DS.data)
```

## Arguments

- DD.dict:

  Data dictionary.

- DS.data:

  Data set.

## Value

A data frame containing the updated data dictionary with missing fields
added in, or NULL if any required pre-checks fail.

## Details

Even though MIN, MAX, and TYPE are not required by dbGaP, our package
was created to use these variables in a series of other checks and
awareness functions (e.g., render_report, values_check, etc.). MIN/MAX
columns will be added as empty columns as dbGaP instructions state that
the MIN and MAX should be the "logical" MIN/MAX for the data, not
necessarily the observed MIN/MAX, which would be study and variable
specific. TYPE will be inferred from the data set and data dictionary
VALUES columns. Note however, that if the VALUES columns are not set up
correctly, then this function can't properly infer the data TYPE from
the data set and data dictionary. If `UNITS` or `VALUES` is missing, it
is added as an empty column (`UNITS` is placed before `VALUES`, which is
kept as the last column of the data dictionary, as dbGaP requires).

## Examples

``` r
# Example
data(ExampleD)
DD.dict.updated <- add_missing_fields(DD.dict.D, DS.data.D)
#> $Message
#> [1] "CORRECTED ERROR: not all required fields were present in the data dictionary. The missing fields (listed below) have now been added! TYPE was inferred from the data, and any missing MIN, MAX, UNITS, or VALUES fields have been added as empty fields."
#> 
#> $Missing
#> [1] "TYPE" "MIN"  "MAX" 
#> 
```
