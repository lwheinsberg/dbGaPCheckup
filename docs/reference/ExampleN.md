# ExampleN

Example data set and data dictionary with intentional errors.

## Usage

``` r
data(ExampleN)
```

## Format

`R data file` that contains two objects:

- DD.dict.N:

  Data dictionary

- DS.data.N:

  Data set

## Source

    DD.path <- system.file("extdata", "3b_SSM_DD_Example2e.xlsx", package = "dbGaPCheckup", mustWork=TRUE)
    DD.dict.N <- readxl::read_xlsx(DD.path)
    DS.path <- system.file("extdata", "DS_Example.txt", package = "dbGaPCheckup", mustWork=TRUE)
    DS.data.N <- read.table(DS.path, header=TRUE, sep="\t", quote="", as.is = TRUE)
    save(DD.dict.N, DS.data.N, file = "ExampleN.rda")
