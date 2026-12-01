# ExampleJ

Example data set and data dictionary with intentional errors.

## Usage

``` r
data(ExampleJ)
```

## Format

`R data file` that contains two objects:

- DD.dict.J:

  Data dictionary

- DS.data.J:

  Data set

## Source

    DD.path <- system.file("extdata", "3b_SSM_DD_Example2d.xlsx", package = "dbGaPCheckup", mustWork=TRUE)
    DD.dict.J <- readxl::read_xlsx(DD.path)
    DS.path <- system.file("extdata", "DS_Example2.txt", package = "dbGaPCheckup", mustWork=TRUE)
    DS.data.J <- read.table(DS.path, header=TRUE, sep="\t", quote="", as.is = TRUE)
    save(DD.dict.J, DS.data.J, file = "ExampleJ.rda")
