# ExampleB

Example data set and data dictionary with intentional errors.

## Usage

``` r
data(ExampleB)
```

## Format

`R data file` that contains two objects:

- DD.dict.B:

  Data dictionary

- DS.data.B:

  Data set

## Source

    DD.path <- system.file("extdata", "3b_SSM_DD_Example1b.xlsx", package = "dbGaPCheckup", mustWork=TRUE)
    DD.dict.B <- readxl::read_xlsx(DD.path)
    DS.path <- system.file("extdata", "DS_Example1b.txt", package = "dbGaPCheckup", mustWork=TRUE)
    DS.data.B <- read.table(DS.path, header=TRUE, sep="\t", quote="", as.is = TRUE)
    save(DD.dict.B, DS.data.B, file = "ExampleB.rda")
