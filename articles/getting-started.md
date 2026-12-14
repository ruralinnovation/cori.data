# Getting Started with CORI Rural Data

Rural America contains multitudes. It is a place of deep economic
resilience and persistent structural challenge — where the loss of a
single employer can reshape a community for a generation, and where a
new business opening can signal something much larger than its balance
sheet would suggest.

The CORI data ecosystem gives researchers, analysts, and practitioners
direct access to the socioeconomic data that describes these dynamics.
This vignette introduces the ecosystem and the consistent interface that
runs across every package.

## The packages

| Package | What it measures | Geography | Years |
|----|----|----|----|
| `cori.data.qcew` | Employment & wages (BLS QCEW) | county, state | 1990–present |
| `cori.data.bds` | Business dynamics (Census BDS) | county, state, nation | 1978–present |
| `cori.data.pep` | Population (Census PEP) | county, state, nation | 2000–present |
| `cori.data.bfs` | Business applications (Census BFS) | county, state, nation | 2004–present |
| `cori.data.bps` | Building permits (Census BPS) | county, metro | 1980–present |
| `cori.data.hu` | Housing units (Census HU) | county, state, nation | 2000–present |
| `cori.data.cog` | Government finance (Census of Governments) | government, county | 1967, 1970–2024 |
| `cori.data.fcc` | Broadband coverage (FCC NBM) | county | 2023–present |
| `cori.data.ipeds` | Higher education (NCES IPEDS) | county, institution | 2010–present |
| `ruraldefinitions` | Rural classifications | county | multiple vintages |

## A consistent interface

Every package uses the same four parameters. Once you learn the pattern
once, you know it everywhere.

``` r

library(cori.data.qcew)
library(cori.data.pep)
library(cori.data.bds)

# The four parameters — same across every package:
#   geography = "county", "state", or "nation"
#   geoids    = character vector of FIPS codes (overrides geography)
#   years     = integer vector of years
#   variables = which variables to return (NULL = all)

get_employment(geography = "county",  years = 2019:2023)
get_population(geography = "county",  years = 2019:2023)
get_business_dynamics(geography = "county", years = 2019:2023)

# Filter to specific places with FIPS codes
get_employment(geoids = c("33009", "54011", "30001"), years = 2019:2023)

NULL
```

All functions return **tidy (long) format** data: one row per
`geoid × year × variable`. The `variable` column names the measure;
`value` holds the number.

    geoid   year  variable      value
    33009   2023  employment    28450
    33009   2022  employment    27810
    54011   2023  employment    12340
    ...

## Your first pull

``` r

library(cori.data.qcew)
library(dplyr)

# Pull county-level employment for the last five years
emp <- get_employment(geography = "county", years = 2019:2023)

glimpse(emp)
#> Rows: 15,709
#> Columns: 4
#> $ geoid    <chr> "01001", "01003", "01005", "01007", "01009", "01011", "01013"…
#> $ year     <int> 2019, 2019, 2019, 2019, 2019, 2019, 2019, 2019, 2019, 2019, 2…
#> $ variable <chr> "employment", "employment", "employment", "employment", "empl…
#> $ value    <dbl> 11107, 76419, 8239, 4602, 8712, 2950, 6922, 44563, 8480, 5218…

# Which counties had the most employment in 2023?
emp |>
  filter(year == 2023) |>
  slice_max(value, n = 10)
#>    geoid year   variable   value
#> 1  06037 2023 employment 4470309
#> 2  17031 2023 employment 2559676
#> 3  36061 2023 employment 2423561
#> 4  48201 2023 employment 2422564
#> 5  04013 2023 employment 2233956
#> 6  48113 2023 employment 1837548
#> 7  06059 2023 employment 1645472
#> 8  06073 2023 employment 1525913
#> 9  53033 2023 employment 1455895
#> 10 12086 2023 employment 1234673
```

## Rural classifications

The `ruraldefinitions` package provides county-level rural/nonrural
classifications across several methodologies:

``` r

library(ruraldefinitions)

# CBSA-based (the CORI standard)
rural <- cbsa_2023
# Returns: geoid | name | year | rural_def | is_rural ("Rural" / "Nonrural")

# Other available definitions

rucc_2023 # USDA Rural-Urban Continuum Codes
#> # A tibble: 3,233 × 5
#>    geoid name   year rural_def                                          is_rural
#>    <chr> <chr> <dbl> <chr>                                              <chr>   
#>  1 01001 RUCC   2023 2. Metro - Counties in metro areas of 250,000 to … Nonrural
#>  2 01003 RUCC   2023 3. Metro - Counties in metro areas of fewer than … Nonrural
#>  3 01005 RUCC   2023 6. Nonmetro - Urban population of 5,000 to 20,000… Rural   
#>  4 01007 RUCC   2023 1. Metro - Counties in metro areas of 1 million p… Nonrural
#>  5 01009 RUCC   2023 1. Metro - Counties in metro areas of 1 million p… Nonrural
#>  6 01011 RUCC   2023 8. Nonmetro - Urban population of fewer than 5,00… Rural   
#>  7 01013 RUCC   2023 6. Nonmetro - Urban population of 5,000 to 20,000… Rural   
#>  8 01015 RUCC   2023 3. Metro - Counties in metro areas of fewer than … Nonrural
#>  9 01017 RUCC   2023 6. Nonmetro - Urban population of 5,000 to 20,000… Rural   
#> 10 01019 RUCC   2023 8. Nonmetro - Urban population of fewer than 5,00… Rural   
#> # ℹ 3,223 more rows
nchs_2023 # NCHS Urban-Rural Classification Scheme
#> # A tibble: 3,144 × 5
#>    geoid name   year rural_def             is_rural
#>    <chr> <chr> <dbl> <chr>                 <chr>   
#>  1 01001 NCHS   2023 3. Medium metro       Nonrural
#>  2 01003 NCHS   2023 4. Small metro        Nonrural
#>  3 01005 NCHS   2023 5. Micropolitan       Rural   
#>  4 01007 NCHS   2023 2. Large fringe metro Nonrural
#>  5 01009 NCHS   2023 2. Large fringe metro Nonrural
#>  6 01011 NCHS   2023 6. Noncore            Rural   
#>  7 01013 NCHS   2023 6. Noncore            Rural   
#>  8 01015 NCHS   2023 4. Small metro        Nonrural
#>  9 01017 NCHS   2023 5. Micropolitan       Rural   
#> 10 01019 NCHS   2023 6. Noncore            Rural   
#> # ℹ 3,134 more rows
uic_2024  # USDA Urban Influence Codes
#> # A tibble: 3,233 × 5
#>    geoid name   year rural_def                                          is_rural
#>    <chr> <chr> <dbl> <chr>                                              <chr>   
#>  1 01001 UIC    2024 4. Small metro (in a metro area with fewer than 1… Nonrural
#>  2 01003 UIC    2024 4. Small metro (in a metro area with fewer than 1… Nonrural
#>  3 01005 UIC    2024 5. Micropolitan, adjacent to a small metro area    Nonrural
#>  4 01007 UIC    2024 1. Large metro (in a metro area with at least 1 m… Nonrural
#>  5 01009 UIC    2024 1. Large metro (in a metro area with at least 1 m… Nonrural
#>  6 01011 UIC    2024 6. Noncore, adjacent to a small metro area         Nonrural
#>  7 01013 UIC    2024 6. Noncore, adjacent to a small metro area         Nonrural
#>  8 01015 UIC    2024 4. Small metro (in a metro area with fewer than 1… Nonrural
#>  9 01017 UIC    2024 5. Micropolitan, adjacent to a small metro area    Nonrural
#> 10 01019 UIC    2024 6. Noncore, adjacent to a small metro area         Nonrural
#> # ℹ 3,223 more rows
```

## Where to go next

- [**Employment
  Rate**](https://ruralinnovation.github.io/cori.data/articles/employment-rate.md)
  — combine QCEW + PEP to build a cross-package employment rate with
  line chart and county map
- [**Working with Tidy
  Data**](https://ruralinnovation.github.io/cori.data/articles/tidy-data.md)
  — filtering, pivoting wide, and joining datasets across packages
- [**Sector
  Analysis**](https://ruralinnovation.github.io/cori.data/articles/sector-analysis.md)
  — CORI super-sectors and what they reveal about rural economic
  composition
- [**Weighted
  Averages**](https://ruralinnovation.github.io/cori.data/articles/weighted-averages.md)
  — why `agg_var` matters and how to use it correctly
- [**Broadband**](https://ruralinnovation.github.io/cori.data/articles/broadband.md)
  — FCC broadband data and its relationship to economic outcomes

## Data sources

> The Center on Rural Innovation’s curation of U.S. Bureau of Labor
> Statistics, *Quarterly Census of Employment and Wages*.
> <https://www.bls.gov/cew/>
>
> The Center on Rural Innovation’s curation of U.S. Census Bureau,
> *Population Estimates Program*.
> <https://www.census.gov/programs-surveys/popest.html>
>
> The Center on Rural Innovation’s curation of U.S. Census Bureau,
> *Business Dynamics Statistics*.
> <https://www.census.gov/programs-surveys/bds.html>
>
> The Center on Rural Innovation’s curation of U.S. Census Bureau,
> *Metropolitan and Micropolitan Statistical Areas (OMB delineations)*.
> <https://www.census.gov/programs-surveys/metro-micro.html>
>
> The Center on Rural Innovation’s curation of USDA Economic Research
> Service, *Rural-Urban Continuum Codes*.
> <https://www.ers.usda.gov/data-products/rural-urban-continuum-codes/>
>
> The Center on Rural Innovation’s curation of National Center for
> Health Statistics, *Urban-Rural Classification Scheme for Counties*.
> <https://www.cdc.gov/nchs/data_access/urban_rural.htm>
>
> The Center on Rural Innovation’s curation of USDA Economic Research
> Service, *Urban Influence Codes*.
> <https://www.ers.usda.gov/data-products/urban-influence-codes/>
>
> This product uses the Census Bureau Data API but is not endorsed or
> certified by the Census Bureau. BLS.gov cannot vouch for the data or
> analyses derived from these data after the data have been retrieved
> from BLS.gov.
