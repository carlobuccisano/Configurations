#!/usr/bin/env python

import subprocess
import json
from time import sleep

data = {}
cmd = ["ddcutil", "getvcp", "10"]
while True:
    value = subprocess.run(cmd, stdout=subprocess.PIPE).stdout.decode('utf8')
    # output looks like this in my case: VCP code 0x10 (Brightness                    ): current value =    20, max value =   100
    percentage = value.split(":")[1].split(",")[0].split("=")[1].strip(" ")
    data['percentage'] = int(percentage)
    print(json.dumps(data), flush=True)
    sleep(0.05)

