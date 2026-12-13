#/bin/bash
export DISPLAY=:0
rm -Rf /tmp/.X0-lock
./killall.sh
export INC=/usr/share/perl5
Xvfb :0 &
sleep 2;
xkbevd -d 0 -bg &
xhost +;  mwm & firefox-esr & xterm -rv & xterm -rv &
while true;
do
  ncat --sh-exec "./response.sh" -p 8888 -l --keep-open -m 100
done
