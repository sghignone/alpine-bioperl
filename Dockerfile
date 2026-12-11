FROM alpine:3.25

LABEL	maintainer="Stefano Ghignone, IPSP-CNR, Turin, Italy, stefano.ghignone[at]cnr.it"
LABEL	version="1.7.8-base"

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
