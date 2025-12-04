
<!-- README.md is generated from README.Rmd. Please edit that file -->

# StoryEDA

The goal of storyEDA is to make exploratory data analysis simple. It
automates repetitive tasks like summary statistics, plots, and variable
type conversions, so statisticians and data scientists can focus on the
questions that truly matter.

## Features

- Generate summary statistics and plots for numeric and categorical
  variables in one line of code.
- Convert variable types with var_types() to better reflect your data.
- Visualize relationships between a response variable and explanatory
  variables.
- Customize plots with optional color palettes, including fun Taylor
  Swift-inspired palettes.

## Installation

You can install the development version of storyEDA with:

Using devtools:

– devtools::install_github(“annafellars/storyEDA”)

Using pak:

– pak::pak(“annafellars/storyEDA”)

## Example

Here are some common examples of how to use storyEDA. We will use the
Palmer Penguins dataset as an example. With one line of code you can get
plots and summary statistics for each variable. The argument plots =
False will exclude the plots and just give summary statistics.

``` r
library(storyEDA)
library(palmerpenguins)
#> Warning: package 'palmerpenguins' was built under R version 4.5.2
#> 
#> Attaching package: 'palmerpenguins'
#> The following objects are masked from 'package:datasets':
#> 
#>     penguins, penguins_raw

eda_summary(penguins)
```

<img src="man/figures/README-example1-1.png" width="100%" /><img src="man/figures/README-example1-2.png" width="100%" /><img src="man/figures/README-example1-3.png" width="100%" />

    #> $Numeric
    #>                         Mean  Median          SD    Min    Max NAs
    #> bill_length_mm      43.92193   44.45   5.4595837   32.1   59.6   2
    #> bill_depth_mm       17.15117   17.30   1.9747932   13.1   21.5   2
    #> flipper_length_mm  200.91520  197.00  14.0617137  172.0  231.0   2
    #> body_mass_g       4201.75439 4050.00 801.9545357 2700.0 6300.0   2
    #> year              2008.02907 2008.00   0.8183559 2007.0 2009.0   0
    #> 
    #> $Factors
    #> $Factors$species
    #>    Adelie Chinstrap    Gentoo 
    #>       152        68       124 
    #> 
    #> $Factors$island
    #>    Biscoe     Dream Torgersen 
    #>       168       124        52 
    #> 
    #> $Factors$sex
    #> female   male   NA's 
    #>    165    168     11

You will notice above that it seems year is being treated as a numeric
variable when it may be better represented as a factor. This allows you
to easily view and switch variable types.

``` r
new_data <- var_types(penguins, convert = list(year = "factor"))
#>            Variable    Type
#> 1           species  factor
#> 2            island  factor
#> 3    bill_length_mm numeric
#> 4     bill_depth_mm numeric
#> 5 flipper_length_mm integer
#> 6       body_mass_g integer
#> 7               sex  factor
#> 8              year integer
#> Converted year -> factor
```

If you have a response variable for your analysis, you can also get
plots for the relationships between the response and explanatory
variables. We will use the new data and an optional Taylor Swift
inspired color palette.

``` r
 storyEDA::eda_summary(new_data, response = "sex", color = "lover")
```

<img src="man/figures/README-example3-1.png" width="100%" /><img src="man/figures/README-example3-2.png" width="100%" /><img src="man/figures/README-example3-3.png" width="100%" /><img src="man/figures/README-example3-4.png" width="100%" />

    #> $Numeric
    #>                         Mean  Median         SD    Min    Max NAs
    #> bill_length_mm      43.92193   44.45   5.459584   32.1   59.6   2
    #> bill_depth_mm       17.15117   17.30   1.974793   13.1   21.5   2
    #> flipper_length_mm  200.91520  197.00  14.061714  172.0  231.0   2
    #> body_mass_g       4201.75439 4050.00 801.954536 2700.0 6300.0   2
    #> 
    #> $Factors
    #> $Factors$species
    #>    Adelie Chinstrap    Gentoo 
    #>       152        68       124 
    #> 
    #> $Factors$island
    #>    Biscoe     Dream Torgersen 
    #>       168       124        52 
    #> 
    #> $Factors$sex
    #> female   male   NA's 
    #>    165    168     11 
    #> 
    #> $Factors$year
    #> 2007 2008 2009 
    #>  110  114  120

The color palette options for those interested are debut, fearless,
speaknow, redTS, reputation, 1989, lover, folklore, evermore, midnights,
TTPD, and TLOASG.

## Contributing

Contributions are welcome! Please open an issue or submit a pull
request.
