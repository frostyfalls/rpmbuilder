FROM quay.io/fedora/fedora:45
RUN dnf -y install rpm-build rpmdevtools dnf-plugins-core && dnf -y clean all
COPY ./rpmbuilder /usr/bin/rpmbuilder
ENV RPMBUILDER_SRC=/src RPMBUILDER_OUT=/out
VOLUME ${RPMBUILDER_SRC} ${RPMBUILDER_OUT}
CMD rpmbuilder
