Bootstrap: docker
From: alpine:3.25

%labels
	author Stefano Ghignone
	maintainer sghignone
	version 1.7.8-base

%post
	# Build tools go in a virtual package removed at the end, to keep the image small.
	apk add --no-cache \
		perl \
		perl-db_file \
		perl-dbd-pg \
		expat \
		libxml2 \
		libxslt
	apk add --no-cache --virtual .build-deps \
		build-base \
		perl-dev \
		perl-app-cpanminus \
		expat-dev \
		libxml2-dev \
		libxslt-dev
	cpanm --quiet --notest Bundle::BioPerl Parallel::ForkManager Tree CJFIELDS/BioPerl-1.7.8.tar.gz
	apk del .build-deps
	rm -rf /root/.cpanm /tmp/*

%test
	perl -MBio::Root::Version -e 'print "BioPerl $Bio::Root::Version::VERSION\n"'
