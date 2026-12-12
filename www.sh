#/bin/bash
export DISPLAY=:0
rm -Rf /tmp/.X0-lock
./killall.sh
export INC=/usr/share/perl5
nohup Xvfb :0 -listen tcp -screen 0 1280x1024x24 &
sleep 2; twm & firefox-esr & xterm -rv & xterm -rv & xhost +
while true;
do
  ncat --sh-exec "./response.sh" -p 8888 -l --keep-open -m 100
done 
