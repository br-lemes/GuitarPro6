FROM i386/ubuntu:16.04

RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    ca-certificates \
    libportaudio2:i386 \
    gtk2-engines:i386 \
    libcrypto++9v5:i386 \
    libpulse0:i386 \
    libsm6:i386 \
    libgl1-mesa-dri:i386 \
    libgl1-mesa-glx:i386 \
    locales \
    && locale-gen en_US.UTF-8 \
    && wget -q -O /tmp/libssl.deb http://security.ubuntu.com/ubuntu/pool/universe/o/openssl098/libssl0.9.8_0.9.8o-7ubuntu3.2.14.04.1_i386.deb \
    && wget -q -O /tmp/libportaudio0.deb http://mirrors.kernel.org/ubuntu/pool/universe/p/portaudio/libportaudio0_18.1-7.1_i386.deb \
    && wget -q -O /tmp/gp6.deb https://downloads.guitar-pro.com/gp6/gp6-full-linux-r11686.deb \
    && dpkg -i /tmp/libssl.deb /tmp/libportaudio0.deb || true \
    && dpkg -i /tmp/gp6.deb || true \
    && apt-get install -y -f --no-install-recommends \
    && dpkg -i /tmp/gp6.deb \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/*.deb

ENV LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8 \
    PULSE_SERVER=unix:/run/pulse/native

CMD ["/opt/GuitarPro6/launcher.sh"]
