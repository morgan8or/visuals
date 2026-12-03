
# visuals

<!-- badges: start -->
<!-- badges: end -->

The goal of visuals is to make creating data visualizations in R easier and 
more beginner friendly. This package provides simple functions that allow 
users to create common graphs without having to write complicated ggplot2 
code. It is designed for students, beginners, and anyone who wants to turn 
their data into clear and understandable visualizations.
The package includes five functions:

create_barplot() creates bar charts to compare categories

create_lineplot() creates line graphs to show trends over time

create_scatterplot() creates scatter plots to show relationships between variables

create_histogram() creates histograms to display data distributions

create_boxplot() creates box plots to compare distributions and identify potential outliers

## Installation

You can install the development version of visuals like so:

``` r
# install.packages("devtools")
devtools::install_github("morgan8or/visuals")
```

## Example

This is a basic example which shows you how to solve a common problem:

``` r
library(visuals)

# Create a bar plot showing the petal length of flowers
create_barplot(iris, "Petal.Length")

# Create a line plot showing sepal length across observations
create_lineplot(iris, "Sepal.Length", "Petal.Length")

# Create a scatter plot showing the relationship between sepal length and petal length
create_scatterplot(iris, "Sepal.Length", "Petal.Length")

# Create a histogram showing the distribution of sepal length
create_histogram(iris, "Sepal.Length")

# Create a box plot comparing petal length across flower species
create_boxplot(iris, "Species", "Petal.Length")
```

# AI Use Statement: I did use AI to help me with this assignment. I was having trouble when trying to push the package from RStudio to GitHub, and used ChatGPT to help troubleshoot and figure out what was wrong. 
