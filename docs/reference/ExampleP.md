# ExampleP

Example data set with intentional errors.

## Usage

``` r
data(ExampleP)
```

## Format

`R data file` that contains a single object:

- DS.data.P:

  Data set

## Source

    DS.path <- system.file("extdata", "DS_Example3b.txt", package = "dbGaPCheckup", mustWork=TRUE)
    DS.data.P <- read.table(DS.path, header=TRUE, sep="\t", quote="", as.is = TRUE)
    save(DS.data.P, file = "ExampleP.rda")
