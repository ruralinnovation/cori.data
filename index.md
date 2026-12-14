# cori.data

> Rural data, made accessible.

At CORI, we believe that understanding rural America starts with good
data. This ecosystem of R packages gives researchers, analysts, and
policy practitioners direct access to the socioeconomic data we use
every day — employment, wages, population, business dynamics, housing,
broadband, and more.

`cori.data` is the **meta-package** for the `cori.data.*` family.
Installing it pulls in every companion package; loading it attaches them
all, so you get immediate access to
[`get_employment()`](https://ruralinnovation.github.io/cori.data.qcew/reference/get_employment.html),
[`get_population()`](https://rdrr.io/pkg/cori.data.pep/man/get_population.html),
[`get_definition()`](https://ruralinnovation.github.io/ruraldefinitions/reference/get_definition.html),
and dozens more without separate
[`library()`](https://rdrr.io/r/base/library.html) calls.
[`cori.data.s3`](https://github.com/ruralinnovation/cori.data.s3) is the
S3/cloud-access layer for the `cori.data.*` family: it provides the
credential management, DuckDB S3 connection helper, and S3 object
functions that every companion package builds on. **Reads require no
local AWS setup** — the package falls back to temporary, read-only
credentials from the CORI credential-vending endpoint automatically.

We’re actively expanding these offerings and would love your
collaboration.

Pull requests, issue reports, and feature requests are all welcome.

------------------------------------------------------------------------

## Getting started

Install `cori.data` and all companion data packages in one call:

> Note: We recommend `force = TRUE` because it forces the `cori.data`
> install process to download the latest version of each of the
> child/companion packages, which avoids a stale or half-updated install
> when the companion packages have coordinated changes.

``` r

# install.packages("devtools")
remotes::install_github("ruralinnovation/cori.data", force = TRUE)

# Install (or update) all cori.data.* companion packages
cori.data::install_data_packages()
```

------------------------------------------------------------------------

## The ecosystem

| Package | What it measures | Geography | Years |
|----|----|----|----|
| [cori.data.bds](https://github.com/ruralinnovation/cori.data.bds) | Business dynamics ([Census BDS](https://www.census.gov/programs-surveys/bds.html)) | county, state, nation | 1978–present |
| [cori.data.bfs](https://github.com/ruralinnovation/cori.data.bfs) | Business applications ([Census BFS](https://www.census.gov/programs-surveys/bfs.html)) | county, state, nation | 2004–present |
| [cori.data.bps](https://github.com/ruralinnovation/cori.data.bps) | Building permits ([Census BPS](https://www.census.gov/construction/bps/)) | county, state, nation | 2000–present |
| [cori.data.cog](https://github.com/ruralinnovation/cori.data.cog) | Government finance ([Census of Governments](https://www.census.gov/programs-surveys/cog.html)) | government, county | 1967, 1970–2024 |
| [cori.data.fcc](https://github.com/ruralinnovation/cori.data.fcc) | Broadband coverage ([FCC NBM](https://broadbandmap.fcc.gov/)) | county | 2023–present |
| [cori.data.hu](https://github.com/ruralinnovation/cori.data.hu) | Housing units ([Census HU](https://www.census.gov/programs-surveys/popest.html)) | county, state, nation | 2000–present |
| [cori.data.ipeds](https://github.com/ruralinnovation/cori.data.ipeds) | Higher education ([NCES IPEDS](https://nces.ed.gov/ipeds/)) | county, institution | 2010–present |
| [cori.data.pep](https://github.com/ruralinnovation/cori.data.pep) | Population ([Census PEP](https://www.census.gov/programs-surveys/popest.html)) | county, state, nation | 2000–present |
| [cori.data.qcew](https://github.com/ruralinnovation/cori.data.qcew) | Employment & wages ([BLS QCEW](https://www.bls.gov/cew/)) | county, state | 1990–present |
| [ruraldefinitions](https://github.com/ruralinnovation/ruraldefinitions) | Rural classifications ([OMB](https://www.census.gov/programs-surveys/metro-micro.html), [USDA ERS](https://www.ers.usda.gov/topics/rural-economy-population/rural-classifications/), [NCHS](https://www.cdc.gov/nchs/data_access/urban_rural.htm)) | county | multiple vintages |

------------------------------------------------------------------------

## Data sources

### BLS Quarterly Census of Employment and Wages (QCEW)

The Quarterly Census of Employment and Wages (QCEW) program,
administered by the U.S. Bureau of Labor Statistics, publishes quarterly
data on employment levels and wages for workers covered by state
unemployment insurance (UI) laws, capturing approximately 95% of all
U.S. jobs. Data are organized by industry using North American Industry
Classification System (NAICS) codes and are available at the county,
state, and national level from 1990 onward. Because QCEW counts are
derived from employer tax filings rather than surveys, they represent a
near-complete census of covered employment rather than an estimate. The
QCEW is the primary source for understanding labor market structure,
wage levels, and industry composition across geographies.

> The Center on Rural Innovation’s curation of U.S. Bureau of Labor
> Statistics, *Quarterly Census of Employment and Wages*.
> <https://www.bls.gov/cew/>
>
> BLS.gov cannot vouch for the data or analyses derived from these data
> after the data have been retrieved from BLS.gov.

------------------------------------------------------------------------

### Census Bureau Business Dynamics Statistics (BDS)

The Business Dynamics Statistics (BDS) program, produced by the U.S.
Census Bureau, provides annual measures of establishment entry and exit,
job creation and destruction, and firm age and size distributions across
the private sector. Data are derived from the Longitudinal Business
Database (LBD), which tracks all U.S. employer establishments over time,
and cover the full private-sector universe from 1978 onward. The BDS is
the primary public dataset for studying the role of new and young
businesses in job growth and for tracking trends in entrepreneurship by
firm size, age, and geography.

> The Center on Rural Innovation’s curation of U.S. Census Bureau,
> *Business Dynamics Statistics*.
> <https://www.census.gov/programs-surveys/bds.html>
>
> This product uses the Census Bureau Data API but is not endorsed or
> certified by the Census Bureau.

------------------------------------------------------------------------

### Census Bureau Population Estimates Program (PEP)

The Population Estimates Program (PEP), administered by the U.S. Census
Bureau, produces annual estimates of the resident population for
counties, states, and the nation between decennial census years.
Estimates are constructed using the most recent decennial census as a
base and incorporate administrative records on births, deaths, and
domestic and international migration from federal sources. County-level
estimates are available from 2000 onward and are updated annually with
vintage-controlled series that supersede prior estimates. The PEP is the
standard source for intercensal population data and is used extensively
in per-capita calculations, federal funding formulas, and demographic
research.

> The Center on Rural Innovation’s curation of U.S. Census Bureau,
> *Population Estimates Program*.
> <https://www.census.gov/programs-surveys/popest.html>
>
> This product uses the Census Bureau Data API but is not endorsed or
> certified by the Census Bureau.

------------------------------------------------------------------------

### Census Bureau Business Formation Statistics (BFS)

The Business Formation Statistics (BFS) program, produced by the U.S.
Census Bureau, provides weekly and quarterly data on new business
applications derived from IRS employer identification number (EIN)
filings. Applications are classified by their projected likelihood of
becoming employer businesses, distinguishing speculative formations from
those likely to hire workers. State- and county-level data are available
from 2004 onward, providing a high-frequency leading indicator of
entrepreneurial activity that predates annual business surveys by
months. The BFS is particularly useful for tracking the pace of business
formation in response to economic shocks and local policy changes.

> The Center on Rural Innovation’s curation of U.S. Census Bureau,
> *Business Formation Statistics*.
> <https://www.census.gov/programs-surveys/bfs.html>
>
> This product uses the Census Bureau Data API but is not endorsed or
> certified by the Census Bureau.

------------------------------------------------------------------------

### Census Bureau Building Permits Survey (BPS)

The Building Permits Survey (BPS), conducted by the U.S. Census Bureau,
collects monthly data on new privately-owned residential construction
units authorized by building permits from permit-issuing jurisdictions
across the country. The survey covers approximately 20,000
permit-issuing places and provides county- and metropolitan-area-level
indicators of housing supply activity from 1980 onward. Because permits
are required before construction begins, the BPS provides one of the
earliest available signals of new housing investment and is widely used
in housing market research and local planning.

> The Center on Rural Innovation’s curation of U.S. Census Bureau, *New
> Residential Construction: Building Permits Survey*.
> <https://www.census.gov/construction/bps/>
>
> This product uses the Census Bureau Data API but is not endorsed or
> certified by the Census Bureau.

------------------------------------------------------------------------

### Census Bureau Housing Unit Estimates (HU)

The Housing Unit Estimates program, produced as part of the U.S. Census
Bureau’s Population Estimates Program, provides annual estimates of the
total number of housing units for counties, states, and the nation.
Estimates use the most recent decennial census housing inventory as a
base and incorporate building permit issuances, demolitions, and
administrative conversions to track changes in the housing stock.
County-level estimates are available from 2000 onward and are updated
annually alongside population estimates. These data are used in federal
allocation formulas, housing policy analysis, and as denominators for
vacancy and occupancy rate calculations.

> The Center on Rural Innovation’s curation of U.S. Census Bureau,
> *Housing Unit Estimates (Population Estimates Program)*.
> <https://www.census.gov/programs-surveys/popest.html>
>
> This product uses the Census Bureau Data API but is not endorsed or
> certified by the Census Bureau.

------------------------------------------------------------------------

### FCC National Broadband Map (NBM)

The National Broadband Map (NBM), administered by the Federal
Communications Commission, provides location-level data on broadband
internet availability across the United States collected from internet
service providers under the Broadband Data Collection (BDC) program. The
BDC was established by the Broadband DATA Act and expanded under the
Infrastructure Investment and Jobs Act of 2021, replacing the prior Form
477 census-block reporting with more precise location-level availability
data. Data are released on a bi-annual schedule (December and June
reference dates) and include coverage by technology type and advertised
upload and download speeds. The NBM is the primary federal source for
identifying unserved and underserved areas and for tracking progress
toward national broadband deployment goals.

> The Center on Rural Innovation’s curation of Federal Communications
> Commission, *National Broadband Map — Broadband Data Collection*.
> <https://broadbandmap.fcc.gov/>
>
> Broadband availability data from the FCC BDC are in the public domain
> (17 U.S.C. § 105).

------------------------------------------------------------------------

### NCES Integrated Postsecondary Education Data System (IPEDS)

The Integrated Postsecondary Education Data System (IPEDS), administered
by the National Center for Education Statistics (NCES), is the annual
census of postsecondary institutions participating in federal student
aid programs (Title IV) — roughly 6,000 colleges, universities and
technical schools. Reporting is mandatory for participants, so IPEDS
covers the universe of Title IV institutions rather than a sample. Data
are collected through a set of component surveys, including
institutional characteristics, completions, graduation rates,
enrollment, finance and staffing, each released provisionally and then
as a revised file the following year. Institution records include each
institution’s address and county, along with its sector, level and
control, which allows awards and outcomes to be aggregated to counties
and broken out by institution type. IPEDS is the standard source for
degree production, institutional capacity and completion outcomes, and
is widely used in workforce, economic development and education
research.

> The Center on Rural Innovation’s curation of U.S. Department of
> Education, National Center for Education Statistics, *Integrated
> Postsecondary Education Data System (IPEDS)*.
> <https://nces.ed.gov/ipeds/>
>
> IPEDS data are in the public domain as a work of the United States
> government (17 U.S.C. § 105).
>
> This product uses IPEDS data retrieved from NCES but is not endorsed
> or certified by NCES or the U.S. Department of Education.

------------------------------------------------------------------------

### Rural Classifications

The `ruraldefinitions` package provides county-level rural/nonrural
classifications drawn from four federal methodologies. The CORI standard
uses Office of Management and Budget (OMB) Core Based Statistical Area
(CBSA) delineations, which classify counties outside of metropolitan
statistical areas as rural. The USDA Economic Research Service
Rural-Urban Continuum Codes (RUCC) extend this by distinguishing
metropolitan counties by population size and nonmetropolitan counties by
degree of urbanization and adjacency to metro areas. The CDC National
Center for Health Statistics (NCHS) urban-rural classification and the
USDA Urban Influence Codes (UIC) offer additional gradations suited to
health research and economic policy contexts, respectively. Each system
reflects different criteria and assumptions, and the choice of
classification can materially affect research conclusions about rural
areas.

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
> certified by the Census Bureau.

------------------------------------------------------------------------

## A consistent interface

Every data package speaks the same language. Once you learn one, you
know them all.

``` r

library(cori.data.qcew)
library(cori.data.pep)
library(cori.data.bds)

# Employment by county, last 5 years
get_employment(geography = "county", years = 2019:2023)

# Population by county, last 5 years
get_population(geography = "county", years = 2019:2023)

# Business dynamics by county, last 5 years
get_business_dynamics(geography = "county", years = 2019:2023)

# Alternatively, you can filter to specific places with FIPS codes
get_employment(geoids = c("33009", "54011", "30001"), years = 2019:2023)
```

All functions return **tidy (long) format** data — one row per
`geoid × year × variable`, ready for `dplyr`, `ggplot2`, and `tidyr`.

------------------------------------------------------------------------

## Rural classifications

The `ruraldefinitions` package gives you county-level rural
classifications across multiple vintages and methodologies:

``` r

library(ruraldefinitions)

# CBSA-based rural/nonrural (the CORI standard)
rural <- get_definition("cbsa", 2023)
# Returns: geoid | name | year | rural_def | is_rural ("Rural" / "Nonrural")

# Other available definitions
get_definition("rucc", 2023)  # USDA Rural-Urban Continuum Codes
get_definition("nchs", 2023)  # NCHS Urban-Rural Classification Scheme
get_definition("uic",  2024)  # USDA Urban Influence Codes
```

------------------------------------------------------------------------

## Cross-package analysis

The real power of the ecosystem comes from combining packages. Here’s a
taste:

``` r

library(cori.data.qcew)
library(cori.data.pep)
library(ruraldefinitions)
library(dplyr)

# Employment rate = covered employment / working-age population (16+)
emp <- get_employment(geography = "county", years = 2010:2023)
pop <- get_population(geography = "county", years = 2010:2023,
                      variables = "population_16plus")

emp_rate <- emp |>
  filter(variable == "employment") |>
  select(geoid, year, employment = value) |>
  left_join(
    pop |> filter(variable == "population_16plus") |>
      select(geoid, year, pop_16plus = value),
    by = c("geoid", "year")
  ) |>
  mutate(emp_rate = employment / pop_16plus)

# Add rural classification and summarize
emp_summary <- emp_rate |> 
  left_join(
    cbsa_2023 |> select(geoid, is_rural),
    by = "geoid"
  ) |> 
  filter(
    !is.na(is_rural)
  ) |> 
  group_by(year, is_rural) |>
  summarize(
    avg_emp_rate = weighted.mean(emp_rate, employment, na.rm = TRUE),
    .groups = "drop")
```

For a full walkthrough — including charts and maps — see the [**Getting
Started
vignette**](https://ruralinnovation.github.io/cori.data/vignettes/getting-started.Rmd).

------------------------------------------------------------------------

## Contributing

We’re a small team building tools for rural researchers, and we welcome
collaborators. If you find a bug, want a feature, or have data we should
add to the ecosystem, open an issue in the [`cori.data` GitHub
repo](https://github.com/ruralinnovation/cori.data) or on any of the
companion package repositories above.

All packages follow the same design principles: tidy output, consistent
parameters, plain-English variable names, and no infrastructure
knowledge required. If you’re building something that fits that model,
we’d love to talk.

------------------------------------------------------------------------

## Terms of use

Data in this ecosystem are curated from U.S. federal agency sources and
provided “as is” without warranty of any kind. The Center on Rural
Innovation processes and packages these data to improve accessibility
for rural research but cannot guarantee their accuracy, completeness, or
timeliness, and cannot vouch for analyses derived from these data after
retrieval.

The following notices are required by the terms of service of the
underlying data providers:

- **Census Bureau:** This product uses the Census Bureau Data API but is
  not endorsed or certified by the Census Bureau.
- **BLS:** BLS.gov cannot vouch for the data or analyses derived from
  these data after the data have been retrieved from BLS.gov.
- **FCC:** Broadband availability data from the FCC Broadband Data
  Collection are in the public domain (17 U.S.C. § 105).

Full terms of service for each provider:

- [Census Bureau API Terms of
  Service](https://www.census.gov/data/developers/about/terms-of-service.html)
- [BLS Terms of
  Service](https://www.bls.gov/developers/termsOfService.htm)
- [FCC National Broadband Map — License and
  Attribution](https://broadbandmap.fcc.gov/about)

## Artifcial Intelligence (AI) disclosure

The `cori.data` package ecosystem was developed with assistance from
generative AI tools, including Anthropic’s Claude (via Claude Code),
which was used to help write and refactor R code, documentation, and
tests. All AI-assisted output was reviewed, tested, and edited by CORI
staff, who remain responsible for the accuracy of the code,
documentation, and the data these packages return.

------------------------------------------------------------------------

## Usage monitoring and credential tagging

The `cori.data` ecosystem includes infrastructure for monitoring S3
access and attributing requests to specific callers. This section
documents the current implementation status and known gaps.

### Credential vending architecture

The credential vending endpoint
(`https://data.ruralinnovation.us/credentials`) issues short-lived,
read-only S3 credentials scoped to a single bucket. The system supports
three caller categories:

| Category | How identified | Session name format |
|----|----|----|
| **Anonymous** | No credentials, or vended credential without `caller` tag | `coridata-anon-{ipHash}-{timestamp}` |
| **Tagged** | Vended credential with explicit `caller` parameter | `coridata-tag-{callerId}-{timestamp}` |
| **Local IAM** | Caller’s own AWS credentials (bypasses vending) | Caller’s IAM identity |

### Current implementation status

| Capability | Status |
|----|----|
| Credential vending endpoint | Deployed, working |
| Read-only, bucket-scoped session credentials | Implemented |
| `caller` parameter in R functions | Implemented (`connect_to_s3(..., caller = "my-app")`) |
| Session name with caller tag in Lambda | Implemented |
| Ambient AWS identity fallback | Implemented |
| S3 server access logging | Enabled on allowlisted buckets |

### Known gaps (as of 2026-09-22, measured)

The four gaps previously listed here were written before any log data
was measured. A full 30-day collection across all logging buckets
(2026-09-22) resolved or invalidated all of them.

1.  Anonymous fingerprinting is coarse — still true, and now known not
    to matter. The `coridata-anon-{ipHash}` fingerprint is a SHA-256 of
    the source IP, and the plaintext `remoteip` sits on the same
    access-log line. Verified: `sha256("71.166.37.202")[0:8]` is exactly
    the observed `56fbb548`. The hash is a lossy copy of a field already
    in the record, so improving it adds nothing that querying `remoteip`
    does not already give.

2.  Internal callers aren’t tagged — still true, and likewise moot.
    Buckets map 1:1 to packages, so the `sourcebucket` partition key
    already answers “which package.” Vended traffic is 209 of 2,073,509
    requests over 30 days (one in 9,921); 91.98% of requests arrive with
    no credential at all and no tagging scheme can ever reach them.

3.  No pre-aggregated log data — the “~30 minutes for 7 days” figure was
    a substantial understatement. A 30-day parse of raw objects took 93
    minutes, 85 of them on `cori.data.fcc` alone. The cost is log OBJECT
    COUNT (~1M/month at ~4 KB each), not data volume. Resolved by
    querying the partition-projected Athena table instead of raw
    objects.

4.  ~~No Athena table~~ — false when written.
    `src/athena/create_table.sql` and `reports.sql` already existed. The
    real defects were that the deployed table’s
    `projection.sourcebucket.values` had drifted from the on-disk file
    (deployed still listed the deleted `cori.data.zip` and omitted
    `cori.data.bfs`/`cori.data.hu`), and that `cori.data.bfs` and
    `cori.data.hu` had server access logging switched off entirely. Both
    fixed 2026-09-22.

### A measurement caveat that supersedes earlier request counts

`COUNT(*)` over these logs counts S3 API calls, not downloads. 99.31% of
`cori.data.fcc`’s anonymous GETs are HTTP 206 range reads, because
DuckDB/httpfs reads parquet in ranges — 1,931,764 API calls against
13,563 distinct objects, a 142x inflation. Other buckets are unaffected.
Use `COUNT(DISTINCT key)` and `SUM(bytessent)` as usage measures. The
concentration conclusion survives the correction: fcc leads on all three
metrics.

### Next steps

See `CLOSE_THE_GAP.md` in this repository for the full gap analysis and
implementation plan.
