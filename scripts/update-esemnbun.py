#!/usr/bin/env python3
"""Refresh only eSemnBun definitions from the verified upstream release bundle."""
import hashlib,io,json,time,urllib.request,zipfile
from pathlib import Path
base='https://esemnbun.md/packages/'
def fetch(url,timeout,attempts=5):
 # One 5xx answer or network error must not fail the run: ask again, waiting longer each time.
 for attempt in range(1,attempts+1):
  try:return urllib.request.urlopen(url,timeout=timeout).read()
  except urllib.error.HTTPError as error:
   if error.code<500 or attempt==attempts:raise
  except OSError:
   if attempt==attempts:raise
  time.sleep(2**attempt)
try:
 r=json.loads(fetch(base+'version.json',30))
except urllib.error.HTTPError as error:
 if error.code==404:print('Package feed not deployed yet.');raise SystemExit(0)
 raise
url=base+'downloads/v'+r['version']+'/esemnbun-package-definitions.zip'
data=fetch(url,90)
assert hashlib.sha256(data).hexdigest()==r['definitions_sha256']
root=Path(__file__).resolve().parents[1]
with zipfile.ZipFile(io.BytesIO(data)) as z:
 for name in ['esemnbun-cli.rb','bucket/esemnbun-cli.json']:
  info=z.getinfo(name);assert info.file_size<100000
  path=root/name;path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(z.read(name))
print('Refreshed eSemnBun',r['version'])
