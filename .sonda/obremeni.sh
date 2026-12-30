# 4 zanke, ki zasedajo procesor, medtem ko teče ukaz
for i in 1 2 3 4; do node -e 'for(;;);' & P="$P $!"; done; "$@"; s=$?; kill $P; exit $s
