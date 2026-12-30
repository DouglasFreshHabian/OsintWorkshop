# 🔎 OSINT Techniques So Powerful They Should Be Illegal!

### 🐧 Fresh Forensics \| Open Source Intelligence Workshop

Welcome to the Fresh Forensics OSINT workshop. This project explores how
publicly available records, research datasets, historical archives, and
open source intelligence tools can be used to discover information,
examine digital footprints, and connect findings across independent
sources.

The goal is to understand the reach and limitations of public
information through practical Linux-based research. We will examine
where datasets come from, how they are published, what their fields
mean, how to process files efficiently, and how to document findings
responsibly.

> ⚠️ **Responsible research:** Public availability does not
> automatically mean unrestricted use. Voter records and research
> datasets may contain personal information and may be subject to state
> laws, licensing terms, privacy restrictions, and permitted-use
> conditions. Do not use this material to target, profile, contact,
> expose, or obtain additional private information about an identifiable
> person. Use synthetic or explicitly authorized records for
> demonstrations involving individual-level searches.

------------------------------------------------------------------------

## 📚 Workshop Topics

-   🗳️ Discovering state voter-file availability and access requirements
-   🧭 Comparing state election data publication policies
-   📥 Finding official dataset download portals
-   🗂️ Understanding county-level and statewide file organization
-   🧹 Processing and validating CSV files with Linux
-   🧪 Exploring research datasets and their documentation
-   🕰️ Investigating historical web publications with the Internet
    Archive
-   🐙 Exploring GitHub-based OSINT tools and collection projects
-   🔗 Understanding data correlation, provenance, and the risks of
    false matches
-   🛡️ Applying privacy, legal, and ethical boundaries to OSINT
    investigations

------------------------------------------------------------------------

## 🗳️ Part 1: State Voter File Availability

We begin with the state-by-state overview maintained by Ballotpedia:

**[Availability of State Voter
Files](https://ballotpedia.org/Availability_of_state_voter_files)**

This resource is a starting point for researching how voter files are
made available across the United States.

Depending on the state, access may involve:

-   Free public downloads
-   Paid data requests
-   Registration or eligibility requirements
-   Researcher or organization qualifications
-   Formal applications
-   Restrictions on permitted use or redistribution

Do not assume that a file is freely reusable simply because a state
provides a download. Check the responsible election authority's current
rules and the terms that apply to the specific file.

### 🔍 Research questions

As you examine each state, record:

1.  Which agency administers the voter file?
2.  Is a public file available?
3.  Is access free or fee-based?
4.  Is an application or eligibility check required?
5.  What fields are included in the published file?
6.  What uses and redistributions are prohibited?
7.  When was the availability information last verified?

**Research note:** Ballotpedia is a discovery resource. Confirm current
access conditions directly with the relevant state election authority
before relying on its information.

------------------------------------------------------------------------

## 🏛️ Part 2: Ohio Voter File Walkthrough

Ohio provides an example of a state election authority publishing
voter-file resources.

**[Ohio Secretary of State Voter Registration
Data](https://www6.ohiosos.gov/ords/f?p=VOTERFTP:HOME)**

The accompanying walkthrough covers the discovery and download process,
including the use of DownThemAll to manage county-level downloads.

### 📥 Download workflow

The walkthrough demonstrates:

1.  Visiting the official Ohio voter-file download portal.
2.  Reviewing the available county-level resources.
3.  Using DownThemAll to manage the download process.
4.  Selecting an appropriate filename mask for the published CSV
    resources.
5.  Identifying downloaded files and checking their actual file types.
6.  Reviewing the accompanying voter-file layout documentation.

For the county-named CSV links demonstrated in the walkthrough, the
DownThemAll filename mask is:

``` text
*text*.csv
```

The filename mask should be checked against the actual link text and
file extensions presented by the website.

------------------------------------------------------------------------

## 🧪 Part 3: Research Datasets

Not all interesting OSINT resources are government records. Academic and
research datasets can provide useful opportunities to study data
structures, identifiers, collection methods, and the limits of
large-scale data analysis.

### 📦 MIT LI Data Set

One of the resources discussed during the stream is:

``` text
LIUsers.7z
```

Described as an MIT LI Data Set for User ID Analytic Research, this
historical research resource is available through the Internet Archive.

The workshop uses it to discuss:

-   Research dataset provenance
-   User identifiers and record structure
-   Dataset documentation
-   Historical context
-   Data quality and completeness
-   Privacy considerations when working with user-level information

**[Internet Archive](https://archive.org/)**

Before using a research dataset, examine its documentation, original
purpose, licensing, collection date, and permitted uses. A historical
research dataset should not be treated as a current directory of
individuals or as authorization to identify or contact its subjects.

------------------------------------------------------------------------

## 🕰️ Part 4: Internet Archive OSINT

The Internet Archive can help researchers investigate historical
versions of websites and discover previously published documentation.

**[Wayback Machine](https://web.archive.org/)**

Areas worth exploring include:

-   Historical versions of government websites
-   Changes to public data portals
-   Previously published dataset documentation
-   Historical download pages
-   Changes in website structure and public information

### 🖥️ Internet Archive CLI

The Internet Archive command-line tool can search the Archive's item
catalog.

Install:

``` bash
apt install internetarchive
```

Verify:

``` bash
ia --version
```

Example catalog searches:

``` bash
ia search 'voter AND statewide'
```

``` bash
ia search 'title:"voter registration"'
```

``` bash
ia search 'subject:elections'
```

Remember that catalog searches and Wayback Machine URL captures are
different services. An item catalog search does not search every
archived webpage.

------------------------------------------------------------------------

## 🐙 Part 5: GitHub's Eye View

Another project explored during the livestream is GitHub's Eye View.

The project describes itself as open source intelligence from **596
GitHub repositories** that scrape publicly available information.

This is an interesting example of how distributed collection projects
can bring together information from many sources.

Topics to consider while examining the project:

-   Repository structure
-   Data sources
-   Collection frequency
-   What information is actually collected
-   How results are stored and presented
-   Source attribution and provenance
-   False positives and stale information
-   Privacy and responsible handling of collected information

Always review the project's documentation and source code before running
it. Do not assume that every repository or collection source has the
same permissions, accuracy, or privacy implications.

------------------------------------------------------------------------

## 🐧 Fresh Forensics

Linux gives us the ability to investigate, process, organize, and
analyze enormous amounts of information using tools that are freely
available.

OSINT is not simply about finding data. It is about understanding where
information came from, what it represents, how reliable it is, and what
conclusions can legitimately be drawn from it.

Sometimes the most interesting discoveries are hiding in plain sight.

**Stay curious. Keep learning. Stay fresh!** 🐧🔎

------------------------------------------------------------------------

*Educational material from Fresh Forensics. Always comply with
applicable laws, dataset licenses, website terms, and privacy
requirements.*
