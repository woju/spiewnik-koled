FROM registry.gitlab.com/islandoftex/images/texlive:latest

RUN apt-get update && apt-get install -y --no-install-recommends \
    graphicsmagick \
    inkscape \
    meson \
    lilypond \
&& apt-get clean \
&& rm -rf /var/lib/apt/lists/*

RUN tlmgr update --self && \
    tlmgr install latex-bin
