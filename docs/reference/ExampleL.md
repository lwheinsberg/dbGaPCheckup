# ExampleL

Example data set and data dictionary with intentional errors.

## Usage

``` r
data(ExampleL)
```

## Format

`R data file` that contains two objects:

- DD.dict.L:

  Data dictionary

- DS.data.L:

  Data set

## Source

    DD.path <- system.file("extdata", "3b_SSM_DD_Example2b.xlsx", package = "dbGaPCheckup", mustWork=TRUE)
    DD.dict.L <- readxl::read_xlsx(DD.path)
    DS.path <- system.file("extdata", "DS_Example2c.txt", package = "dbGaPCheckup", mustWork=TRUE)
    DS.data.L <- read.table(DS.path, header=TRUE, sep="\t", quote="", as.is = TRUE)
    save(DD.dict.L, DS.data.L, file = "ExampleL.rda")
