# 1. Preprocess ALL .c files into qstr.i.last
python3 ../../../../py/makeqstrdefs.py pp gcc -E -DNO_QSTR -I. -Imicropython_embed -Imicropython_embed/port output micropython_embed/genhdr/qstr.i.last sources micropython_embed/py/*.c micropython_embed/extmod/*.c micropython_embed/port/*.c micropython_embed/shared/runtime/*.c

# 2. Generate moduledefs.h from that full preprocessed file (includes json + all other modules)
python3 ../../../../py/makemoduledefs.py micropython_embed/genhdr/qstr.i.last > micropython_embed/genhdr/moduledefs.h

# 3. Split ALL QSTRs from qstr.i.last
python3 ../../../../py/makeqstrdefs.py split qstr micropython_embed/genhdr/qstr.i.last micropython_embed/genhdr/qstr _

# 4. Concatenate all .qstr files into qstrdefs.collected.h
python3 ../../../../py/makeqstrdefs.py cat qstr _ micropython_embed/genhdr/qstr _ > micropython_embed/genhdr/qstrdefs.collected.h

# 5. Generate the complete qstrdefs.generated.h
python3 ../../../../py/makeqstrdata.py micropython_embed/py/qstrdefs.h micropython_embed/genhdr/qstrdefs.collected.h > micropython_embed/genhdr/qstrdefs.generated.h
