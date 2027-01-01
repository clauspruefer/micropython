# extract qstr
python3 ../../../py/makeqstrdefs.py pp "gcc -Imicropython_embed -Imicropython_embed/port -DNO_QSTR" output micropython_embed/genhdr/qstr.i.last micropython_embed/extmod/modjson.c

# run makemoduledefs.py
python3 ../../../../py/makemoduledefs.py micropython_embed/py/*.c micropython_embed/extmod/*.c > micropython_embed/genhdr/moduledefs.h
