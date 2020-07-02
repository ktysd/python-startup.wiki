for i in *.png; do

output=`basename $i .png`.jpg
x0=120
y0=15
x1=230
y1=35
convert \
$i \
\( -clone 0 -fill white -colorize 100 -fill black \
-draw "polygon ${x0},${y0} ${x1},${y0} ${x1},${y1} ${x0},${y1}" \
-alpha off -write mpr:mask +delete \) \
-mask mpr:mask -blur 10x5 +mask ../$output

done
