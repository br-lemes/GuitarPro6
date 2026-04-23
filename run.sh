#!/bin/sh

docker run --name gp6 \
    -e DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix \
    --device /dev/snd \
    -v /run/user/1000/pulse:/run/pulse:ro \
    -v /home/breno/GuitarPro6:/root/drive \
    -v /home/breno/GuitarPro6/home.config/Arobas\ Music:/root/.config/Arobas\ Music \
    -v /home/breno/GuitarPro6/home.ArobasMusic:/root/.ArobasMusic \
    -v /home/breno/GuitarPro6/updater:/opt/GuitarPro6/updater:ro \
    -v /home/breno/GuitarPro6/Data:/opt/GuitarPro6/Data:ro \
    br-lemes/guitar-pro-6
