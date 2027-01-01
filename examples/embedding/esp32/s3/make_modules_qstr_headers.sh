# extract qstr
python3 ../../../../py/makeqstrdefs.py pp gcc output micropython_embed/genhdr/qstr.i.last ../../../../extmod/modjson.c

# run makemoduledefs.py
python3 ../../../../py/makemoduledefs.py micropython_embed/py/*.c micropython_embed/extmod/*.c > micropython_embed/genhdr/moduledefs.h
