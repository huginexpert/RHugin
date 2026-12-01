# RHugin

RHugin is a middleware built to enable R developers to use the HUGIN API from any R program.

## Installation

### Dependencies

Before installing RHugin, run the following in an R session to install all required
R packages (devtools, BiocManager, Rgraphviz and stringr):

```r
install.packages(c("devtools", "BiocManager", "stringr"))
BiocManager::install("Rgraphviz")
```

On Windows, also make sure [Rtools](https://cran.r-project.org/bin/windows/Rtools/)
is installed and matches your R version, since RHugin is compiled from source.

### Hugin Developer and Researcher

The newest version of RHugin is now on github instead of r-forge.
To install the package run:
```r
devtools::install_github("huginexpert/rhugin")
```

The master branch should also work for other versions of Hugin.

During installations, a few warnings may show up in the output log. These can safely be ignored.

### Hugin Lite

To install the package run:
`devtools::install_github("huginexpert/rhugin@Hugin_lite")`

### Not supported

The Hugin versions Education and Explorer can not be used with RHugin.

## Activating the library

After installing **RHugin**, you need to load the library in your R session so that its functions become available.

Run the following command to activate it:

```r
library(RHugin)
```

## Who Maintains RHugin ?

RHugin is currently maintained by Hugin Expert.
Please visit our website [here](http://www.hugin.com).

## Who Started developing RHugin ?

RHugin was initiated by Kjell Konis (kjellpk) at his [GitHub](https://github.com/kjellpk/RHugin).

## How To Get Help?

For assistance with the RHugin package please contact <support@hugin.com>
