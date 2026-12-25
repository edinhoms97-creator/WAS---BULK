import re, sys
# Imprime o centro (x y) do view com resource-id btn_was_bulk num dump do uiautomator.
try:
    x = open(sys.argv[1], encoding="utf-8").read()
except Exception:
    sys.exit(0)
m = re.search(r'resource-id="com\.bulksender\.was\.pro:id/btn_was_bulk"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', x)
if m:
    a, b, c, d = map(int, m.groups())
    print((a + c) // 2, (b + d) // 2)
