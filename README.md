# alpine-bioperl

[![Base: Alpine 3.25](https://img.shields.io/badge/base-Alpine%203.25-0D597F?logo=alpinelinux&logoColor=white)](https://alpinelinux.org/)
[![BioPerl 1.7.8](https://img.shields.io/badge/BioPerl-1.7.8-39457E?logo=perl&logoColor=white)](https://metacpan.org/dist/BioPerl)
[![Docker](https://img.shields.io/badge/Docker-ready-2496ED?logo=docker&logoColor=white)](#docker)
[![Apptainer / Singularity](https://img.shields.io/badge/Apptainer%20%2F%20Singularity-ready-1D2D44)](#apptainer--singularity)
[![Apptainer SIF on GHCR](https://img.shields.io/badge/SIF-ghcr.io-1D2D44?logo=github)](https://github.com/users/sghignone/packages/container/package/alpine-bioperl)
[![Docker pulls](https://img.shields.io/docker/pulls/sghignone/alpine-bioperl?logo=docker&logoColor=white)](https://hub.docker.com/r/sghignone/alpine-bioperl)
[![Image size (base)](https://img.shields.io/docker/image-size/sghignone/alpine-bioperl/1.7.8-base?label=size%20base)](https://hub.docker.com/r/sghignone/alpine-bioperl/tags)
[![Image size (remotedb)](https://img.shields.io/docker/image-size/sghignone/alpine-bioperl/1.7.8-remotedb?label=size%20remotedb)](https://hub.docker.com/r/sghignone/alpine-bioperl/tags)
[![License: MIT](https://img.shields.io/github/license/sghignone/alpine-bioperl)](LICENSE)
[![Last commit](https://img.shields.io/github/last-commit/sghignone/alpine-bioperl)](https://github.com/sghignone/alpine-bioperl/commits/master)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25108966.svg)](https://doi.org/10.5281/zenodo.25108966)
[![bio.tools](https://img.shields.io/badge/bio.tools-alpine--bioperl-blue)](https://bio.tools/alpine-bioperl)

Lightweight [BioPerl](https://bioperl.org/) containers built on Alpine Linux, for
workstations (Docker) and HPC clusters (Apptainer / Singularity).

Most BioPerl images are built on Debian and weigh 250–600 MB. alpine-bioperl keeps the
same BioPerl toolkit in a much smaller image: compilers and development headers are
used only during the build and removed in the same layer, so the final image holds
just Perl, BioPerl and the libraries they need at run time.

![alpine-bioperl at a glance: layer stack of Alpine Linux 3.25, Perl and BioPerl 1.7.8 (base) with an optional remotedb layer for GenBank, GenPept, Taxonomy, EMBL, SwissProt and RefSeq; one image for Docker and Apptainer; download size 25 MB (base) and 26 MB (remotedb) versus 129 MB (old image) and 186 MB (BioContainers)](docs/alpine-bioperl_infographic.jpg)

## Variants

| Moving tag | Fixed tag (release 1.7.8-1) | Recipes | Content | Size (uncompressed / download) |
|---|---|---|---|---|
| `1.7.8-base` (= `latest`) | `1.7.8-1-base` | `Dockerfile`, `alpine-bioperl-base.def` | BioPerl 1.7.8 core, Bundle::BioPerl, Parallel::ForkManager, Tree, XML::LibXML, DB_File, DBD::Pg | 121 MB / 25 MB |
| `1.7.8-remotedb` | `1.7.8-1-remotedb` | `Dockerfile.remotedb`, `alpine-bioperl-remotedb.def` | base + remote database access over HTTPS | 128 MB / 26 MB |

For comparison, the previous image (BioPerl 1.7.7 on `alpine:latest`) was 557 MB / 129 MB.

### What the base image covers

BioPerl core modules for everyday sequence work: reading and writing sequence formats
(`Bio::SeqIO`), parsing BLAST/HMMER/other search reports (`Bio::SearchIO`), multiple
alignments (`Bio::AlignIO`, `Bio::SimpleAlign`), phylogenetic trees (`Bio::TreeIO`),
sequence features and annotation, translation and other sequence utilities.

### What remotedb adds

Since BioPerl 1.7.3 the modules that query online databases are no longer part of the
core distribution. The `remotedb` variant installs them:

| Module(s) | Distribution | Database |
|---|---|---|
| `Bio::DB::GenBank`, `Bio::DB::GenPept`, `Bio::DB::Query::GenBank` | Bio-DB-NCBIHelper | NCBI nucleotide and protein |
| `Bio::DB::EntrezGene`, `Bio::DB::Taxonomy` (entrez) | Bio-DB-NCBIHelper | NCBI Gene and Taxonomy |
| `Bio::DB::EUtilities` | Bio-EUtilities | any NCBI Entrez database via E-utilities |
| `Bio::DB::EMBL` | Bio-DB-EMBL | ENA / EMBL |
| `Bio::DB::SwissProt` | Bio-DB-SwissProt | UniProtKB/Swiss-Prot |
| `Bio::DB::RefSeq` | Bio-DB-RefSeq | NCBI RefSeq |
| `Bio::DB::BioFetch` | Bio-DB-BioFetch | EBI dbfetch |

`LWP::Protocol::https` and CA certificates are included, so the queries work over HTTPS.

## Versions and tags

Releases of this repository are numbered `<BioPerl version>-<revision>`, e.g. `1.7.8-1`. The revision counts changes to the recipes for the same BioPerl version (`1.7.8-2`, `1.7.8-3`, …) and restarts at 1 when BioPerl changes. Each release is a git tag (`v1.7.8-1`), archived on Zenodo, and publishes the same two kinds of tags on Docker Hub (Docker images) and on the GitHub Container Registry (Apptainer `.sif` images):

- **moving tags**, e.g. `1.7.8-base` and `latest`: always the newest revision of that variant;
- **fixed tags**, e.g. `1.7.8-1-base`: one build, never overwritten.

For a paper, cite the fixed tag (or the image digest) in the methods, e.g. *BioPerl 1.7.8 (container sghignone/alpine-bioperl:1.7.8-1-base)* or, with Apptainer, *ghcr.io/sghignone/alpine-bioperl:1.7.8-1-base*. The first release, `v1.7.8` (December 2026), predates this scheme.

## Usage

Docker and Apptainer use **different registries**. Pick the section for the tool installed on your machine: you do not need both.

| You use | Images are on | Command |
|---|---|---|
| Docker (laptop, workstation) | Docker Hub, `sghignone/alpine-bioperl` | `docker pull` |
| Apptainer / Singularity (servers, HPC) | GitHub Container Registry, `ghcr.io/sghignone/alpine-bioperl` | `apptainer pull oras://` |

### Docker

```bash
docker pull sghignone/alpine-bioperl:1.7.8-base
docker run --rm sghignone/alpine-bioperl:1.7.8-base            # prints the BioPerl version
docker run --rm -v "$PWD":/data -w /data sghignone/alpine-bioperl:1.7.8-base perl my_script.pl
```

Fetch a GenBank record with the remotedb variant:

```bash
docker run --rm sghignone/alpine-bioperl:1.7.8-remotedb perl -MBio::DB::GenBank -e \
  'my $s = Bio::DB::GenBank->new->get_Seq_by_acc("J00522"); print $s->desc, "\n"'
```

### Apptainer / Singularity

1. Download the ready-made `.sif` file (once). Copy the line for the variant you want:

   ```bash
   apptainer pull alpine-bioperl_1.7.8-base.sif     oras://ghcr.io/sghignone/alpine-bioperl:1.7.8-base
   apptainer pull alpine-bioperl_1.7.8-remotedb.sif oras://ghcr.io/sghignone/alpine-bioperl:1.7.8-remotedb
   ```

   This downloads the `.sif` built in GitHub Actions from the `.def` recipe of this repository: nothing to convert, no root access, no account needed. With SingularityCE, write `singularity` in place of `apptainer`.

2. Run your script:

   ```bash
   apptainer exec alpine-bioperl_1.7.8-base.sif perl my_script.pl
   ```

**Alternatives**, if `oras://` does not work on your system (very old Apptainer/Singularity, or a firewall that blocks ghcr.io):

- convert the Docker Hub image to a `.sif` while pulling:

  ```bash
  apptainer pull alpine-bioperl_1.7.8-base.sif docker://sghignone/alpine-bioperl:1.7.8-base
  ```

- build it yourself from the recipe (needs root or `--fakeroot`):

  ```bash
  apptainer build alpine-bioperl_1.7.8-base.sif alpine-bioperl-base.def
  apptainer test alpine-bioperl_1.7.8-base.sif
  ```

## Building

```bash
docker build -t sghignone/alpine-bioperl:1.7.8-base .
docker build -f Dockerfile.remotedb -t sghignone/alpine-bioperl:1.7.8-remotedb .
```

Both recipes pin Alpine 3.25 and BioPerl 1.7.8, so rebuilding gives the same software
versions.

## Distribution

- Recipes (source): https://github.com/sghignone/alpine-bioperl
- Docker images: https://hub.docker.com/r/sghignone/alpine-bioperl
- Apptainer images (`.sif`): https://github.com/users/sghignone/packages/container/package/alpine-bioperl
- Archived releases: https://doi.org/10.5281/zenodo.25108966
- bio.tools entry: https://bio.tools/alpine-bioperl

Builds of BioPerl 1.7.7 and earlier were published on Singularity Hub, which closed in
2021; use the images above instead.

## Citation

If you use these containers in your work, please cite them:

> Ghignone S. alpine-bioperl: lightweight BioPerl containers for Docker and Apptainer.
> Zenodo. https://doi.org/10.5281/zenodo.25108966

The DOI above always points to the latest release; the DOI of this version (v1.7.8) is
[10.5281/zenodo.25108967](https://doi.org/10.5281/zenodo.25108967). Full metadata are in
[CITATION.cff](CITATION.cff) (GitHub shows a ready-made reference under *Cite this repository*).

## License

The recipes and documentation in this repository are released under the [MIT License](LICENSE).
The software installed inside the images keeps its own license: BioPerl and the other
CPAN modules are distributed under the Perl 5 license (Artistic / GPL), and Alpine Linux
packages under their respective licenses.

The Perl camel image used in the infographic is a trademark of O'Reilly Media, Inc. Used with permission.

## Author

Stefano Ghignone, CNR-IPSP, Turin, Italy.
