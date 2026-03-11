rng() {
    echo "m=2^52;"\
         "a=25214903917;"\
         "c=11;mi=101559956668416;"\
         "min=101559956668416;"\
         "max=3554598483394559;"\
         "(a * $x + c)%m%max+min" | bc;

}
b10t36() {
    echo "obase=36;$1" | bc;
    }

b36t10(){
    echo "ibase=36;$1" | bc;
    }

BASE36=($(echo {0..9} {A..Z}));

if [[ -e ".seed" ]]; then
    x=$(cat .seed)
else
    x=$(date +%s);
fi

for i in $(seq 1 ${1:-1}); do
    x=$(rng 10);
    for i in $(b10t36 $x); do echo -n ${BASE36[10#$i]}; done; echo
done

echo "$x" > .seed;

