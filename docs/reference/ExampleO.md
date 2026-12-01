# ExampleO

Example data set with intentional errors.

## Usage

``` r
data(ExampleO)
```

## Format

`R data file` that contains a single object:

- DS.data.O:

  Data set

## Source

    DS.path <- system.file("extdata", "DS_Example3.txt", package = "dbGaPCheckup", mustWork=TRUE)
    DS.data.O <- read.table(DS.path, header=TRUE, sep="\t", quote="", as.is = TRUE)
    save(DS.data.O, file = "ExampleO.rda")
