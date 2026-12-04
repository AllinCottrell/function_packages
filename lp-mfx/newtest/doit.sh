#!/bin/bash

for f in *.inp ; do
	gretlcli -b $f > output/${f%.inp}.out
done
