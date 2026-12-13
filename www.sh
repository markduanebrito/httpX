#/bin/bash
export DISPLAY=:0
dbus-launch
sudo /etc/init.d/x11-common start
rm -Rf /tmp/.X0-lock
./killall.sh
export INC=/usr/share/perl5
Xvfb :0 -screen 0 1920x1080x24 &
sleep 2;
xkbevd -d 0 -bg &
xhost +;  fvwm & firefox & xterm -rv & xterm -rv &
sleep 1;
xwd -root -display :0 -out screen.xwd ; convert screen.xwd screen.jpg 
while true;
do
  ncat --sh-exec "./response.sh" --allow 127.0.0.1 -p 8888 -l --keep-open -m 100
done
