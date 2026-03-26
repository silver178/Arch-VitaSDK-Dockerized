FROM archlinux:multilib-devel

ENV VITASDK=/usr/local/vitasdk
ENV PATH=${PATH}:${VITASDK}/bin

WORKDIR /build

RUN\
	echo "Updating" && \
	pacman-key --init && \
	pacman -Syu --noconfirm && \
	echo "Installing software" && \
	pacman -S sudo wget curl make cmake git python --noconfirm

RUN\
	git clone https://github.com/vitasdk/vdpm && \
	cd vdpm && \
	./bootstrap-vitasdk.sh && \
  ./install-all.sh
