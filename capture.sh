export DISPLAY=:0
xwd -root -display :0 -out screen.xwd ; convert -quality 48 -strip screen.xwd screen.jpg
