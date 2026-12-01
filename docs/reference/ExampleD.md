# ExampleD

Example data set and data dictionary with intentional errors.

## Usage

``` r
data(ExampleD)
```

## Format

`R data file` that contains two objects:

- DD.dict.D:

  Data dictionary

- DS.data.D:

  Data set

## Source

    path <- system.file("extdata", "3b_SSM_DD_Example2f.xlsx", package = "dbGaPCheckup", mustWork=TRUE)
    DD.dict.D <- readxl::read_xlsx(path)
    DS.path <- system.file("extdata", "DS_Example.txt", package = "dbGaPCheckup", mustWork=TRUE)
    DS.data.D <- read.table(DS.path, header=TRUE, sep="\t", quote="", as.is = TRUE)
    save(DD.dict.D, DS.data.D, file = "ExampleD.rda")
