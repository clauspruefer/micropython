# 1. Preprocess ALL .c files into qstr.i.last
python3 ../../../../py/makeqstrdefs.py pp gcc -E -DNO_QSTR -I. -Imicropython_embed -Imicropython_embed/port output micropython_embed/genhdr/qstr.i.last sources micropython_embed/py/*.c micropython_embed/extmod/*.c micropython_embed/port/*.c micropython_embed/shared/runtime/*.c

# 2. Generate moduledefs.h from that full preprocessed file (includes json + all other modules)
python3 ../../../../py/makemoduledefs.py micropython_embed/genhdr/qstr.i.last > micropython_embed/genhdr/moduledefs.h

# 3. Generate micropython_embed/genhdr/qstrdefs.collected.h
python3 -c '
import re
data = open("micropython_embed/genhdr/qstr.i.last", errors="ignore").read()
qstrs = sorted(set(re.findall(r"\bMP_QSTR_([A-Za-z0-9_]+)\b", data)))
open("micropython_embed/genhdr/qstrdefs.collected.h", "w").write("\n".join(f"Q({q})" for q in qstrs) + "\n")
print(f"Collected {len(qstrs)} QSTRs")
'

# 4. Preprocess py/qstrdefs.h with your mpconfigport.h flags
gcc -E -DNO_QSTR -I. -Imicropython_embed -Imicropython_embed/port micropython_embed/py/qstrdefs.h > micropython_embed/genhdr/qstrdefs.preprocessed.h

# 5. Generate the final qstrdefs.generated.h from both preprocessed files
python3 ../../../../py/makeqstrdata.py micropython_embed/genhdr/qstrdefs.preprocessed.h micropython_embed/genhdr/qstrdefs.collected.h > micropython_embed/genhdr/qstrdefs.generated.h
