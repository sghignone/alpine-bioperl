# alpine-bioperl
Singularity-recipe and docker-file, based on Alpine Linux 3.25, for BioPerl version 1.7.8.

## Variants
| Tag | Recipes | Content |
|---|---|---|
| `1.7.8-base` | `Dockerfile`, `Singularity` | BioPerl 1.7.8 core + Bundle::BioPerl, Parallel::ForkManager, Tree |
| `1.7.8-remotedb` | `Dockerfile.remotedb`, `Singularity.remotedb` | base + remote database access: Bio::DB::GenBank/GenPept/EntrezGene/Taxonomy (NCBIHelper), Bio::DB::EUtilities, EMBL, SwissProt, RefSeq, BioFetch, HTTPS support |

Build: `docker build -t sghignone/alpine-bioperl:1.7.8-base .` or `docker build -f Dockerfile.remotedb -t sghignone/alpine-bioperl:1.7.8-remotedb .`


## Distribution
### singularity-hub

[![https://www.singularity-hub.org/static/img/hosted-singularity--hub-%23e32929.svg](https://www.singularity-hub.org/static/img/hosted-singularity--hub-%23e32929.svg)](https://singularity-hub.org/collections/4244)

### singularity Library 
https://cloud.sylabs.io/library/sghignone/toolbox/alpine-bioperl

### dokerhub
https://hub.docker.com/repository/docker/sghignone/alpine-bioperl
