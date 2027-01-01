# extract qstr
python3 ../../../../py/makeqstrdefs.py pp gcc -E -DNO_QSTR -Imicropython_embed -Imicropython_embed/port output micropython_embed/genhdr/qstr.i.last sources micropython_embed/extmod/modjson.c

# run makemoduledefs.py
python3 ../../../../py/makemoduledefs.py micropython_embed/py/*.c micropython_embed/extmod/*.c > micropython_embed/genhdr/moduledefs.h
