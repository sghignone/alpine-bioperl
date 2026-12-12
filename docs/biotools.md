# bio.tools registration: alpine-bioperl

Content ready to paste into the bio.tools registration form (https://bio.tools/register).
bio.tools has no "alpine-bioperl" entry yet (checked 12/12/2026); BioPerl itself is `biotools:bioperl`.

## Summary

| Field | Value |
|---|---|
| Name | alpine-bioperl |
| bio.tools ID (suggested) | `alpine-bioperl` |
| Short description | Lightweight BioPerl containers built on Alpine Linux, for workstations (Docker) and HPC clusters (Apptainer / Singularity). |
| Homepage | https://github.com/sghignone/alpine-bioperl |
| Version | 1.7.8 |
| Tool type | Library; Suite |
| Operating system | Linux, Mac, Windows (any host that runs Docker, Apptainer or SingularityCE) |
| Programming language | Perl |
| License | MIT (recipes and documentation; BioPerl inside keeps the Perl 5 license) |
| Cost | Free of charge |
| Accessibility | Open access |
| Maturity | Mature |

### Long description

alpine-bioperl packages BioPerl 1.7.8 in minimal Alpine Linux containers (alpine:3.25).
Build tools are removed in the same layer, so the base image is about 121 MB (25 MB download),
versus 250-600 MB for Debian-based BioPerl images. Two variants are provided:
`1.7.8-base` (BioPerl core: SeqIO, SearchIO, AlignIO, TreeIO, features and annotation) and
`1.7.8-remotedb` (base plus the remote database clients removed from core BioPerl since 1.7.3:
NCBI GenBank/GenPept/Entrez Gene/Taxonomy, EUtilities, EMBL/ENA, Swiss-Prot, RefSeq, BioFetch,
over HTTPS). Images run with Docker or are pulled directly by Apptainer/Singularity on HPC
clusters without root access.

## Function (EDAM)

| Operation | EDAM |
|---|---|
| Data handling | `operation_2409` |
| Format conversion | `operation_0335` |
| Parsing | `operation_1812` |
| Data retrieval | `operation_2422` (remotedb variant) |

Input / output (optional): Sequence (`data_2044`) in FASTA (`format_1929`) and GenBank format (`format_1936`); Sequence alignment (`data_0863`); Phylogenetic tree (`data_0872`).

## Topics (EDAM)

| Topic | EDAM |
|---|---|
| Bioinformatics | `topic_0091` |
| Sequence analysis | `topic_0080` |
| Software engineering | `topic_3372` |
| Data management | `topic_3071` |

## Links

| Type | URL |
|---|---|
| Repository | https://github.com/sghignone/alpine-bioperl |
| Issue tracker | https://github.com/sghignone/alpine-bioperl/issues |
| Registry (Docker Hub) | https://hub.docker.com/r/sghignone/alpine-bioperl |

## Download

| Type | URL | Note |
|---|---|---|
| Container file | https://hub.docker.com/r/sghignone/alpine-bioperl | `docker pull sghignone/alpine-bioperl:1.7.8-base` / `apptainer pull docker://sghignone/alpine-bioperl:1.7.8-base` |
| Container file | https://hub.docker.com/r/sghignone/alpine-bioperl/tags | `1.7.8-remotedb` variant |
| Source code | https://github.com/sghignone/alpine-bioperl | Dockerfile and Apptainer/Singularity recipes |
| Source package | https://doi.org/10.5281/zenodo.25108967 | Zenodo archive of v1.7.8 |

## Documentation

| Type | URL |
|---|---|
| General / Installation instructions | https://github.com/sghignone/alpine-bioperl#readme |
| Citation instructions | https://github.com/sghignone/alpine-bioperl/blob/master/CITATION.cff |
| Terms of use | https://github.com/sghignone/alpine-bioperl/blob/master/LICENSE |

## Publication

| Field | Value |
|---|---|
| DOI | 10.5281/zenodo.25108966 (concept DOI, always the latest version) |
| Type | Other |

## Relation

| Type | Tool |
|---|---|
| uses | `biotools:bioperl` |

## Credit

| Field | Value |
|---|---|
| Name | Stefano Ghignone |
| Type | Person |
| Role | Developer; Maintainer; Primary contact |
| ORCID | https://orcid.org/0000-0002-2033-2286 |
| Affiliation | Institute for Sustainable Plant Protection (IPSP), National Research Council (CNR), Torino, Italy |

## Tags / keywords

bioperl, perl, container, docker, apptainer, singularity, alpine-linux, hpc

## After registration

- Add the bio.tools badge to the README: `[![bio.tools](https://img.shields.io/badge/bio.tools-alpine--bioperl-blue)](https://bio.tools/alpine-bioperl)`.
- Add `- type: other` identifier `biotools:alpine-bioperl` to CITATION.cff (optional).
