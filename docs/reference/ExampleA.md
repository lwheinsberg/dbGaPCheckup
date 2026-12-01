# ExampleA

Example data set and data dictionary with no errors.

## Usage

``` r
data(ExampleA)
```

## Format

`R data file` that contains two objects:

- DD.dict.A:

  Data dictionary

- DS.data.A:

  Data set

## Source

    DD.path <- system.file("extdata", "3b_SSM_DD_Example1.xlsx", package = "dbGaPCheckup", mustWork=TRUE)
    DD.dict.A <- readxl::read_xlsx(DD.path)
    path <- system.file("extdata", "DS_Example.txt", package = "dbGaPCheckup", mustWork=TRUE)
    DS.data.A <- read.table(DS.path, header=TRUE, sep="\t", quote="", as.is = TRUE)
    save(DD.dict.A, DS.data.A, file = "ExampleA.rda")
