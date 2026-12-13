FROM alpine:3.25

ARG	BUILD_DATE
# Container revision, set by the workflow from the release tag (v<BioPerl version>-<revision>).
ARG	REVISION=dev
LABEL	org.opencontainers.image.title="alpine-bioperl (base)" \
		org.opencontainers.image.description="Lightweight BioPerl 1.7.8 on Alpine Linux, for Docker and Apptainer/Singularity" \
		org.opencontainers.image.version="1.7.8-${REVISION}-base" \
		org.opencontainers.image.authors="Stefano Ghignone, CNR-IPSP, Turin, Italy <stefano.ghignone[at]cnr.it>" \
		org.opencontainers.image.url="https://github.com/sghignone/alpine-bioperl" \
		org.opencontainers.image.source="https://github.com/sghignone/alpine-bioperl" \
		org.opencontainers.image.licenses="MIT AND (Artistic-1.0-Perl OR GPL-1.0-or-later)" \
		org.opencontainers.image.created="${BUILD_DATE}" \
		org.opencontainers.image.base.name="docker.io/library/alpine:3.25"

# Build tools go in a virtual package removed in the same layer, to keep the image small.
RUN	apk add --no-cache \
		perl \
		perl-db_file \
		perl-dbd-pg \
		expat \
		libxml2 \
		libxslt \
	&& apk add --no-cache --virtual .build-deps \
		build-base \
		perl-dev \
		perl-app-cpanminus \
		expat-dev \
		libxml2-dev \
		libxslt-dev \
	&& cpanm --quiet --notest Bundle::BioPerl Parallel::ForkManager Tree CJFIELDS/BioPerl-1.7.8.tar.gz \
	&& apk del .build-deps \
	&& rm -rf /root/.cpanm /tmp/*

CMD	["perl", "-MBio::Root::Version", "-e", "print \"BioPerl $Bio::Root::Version::VERSION\\n\""]
