#!/usr/bin/bash -eu
set -o pipefail

if [ -d $1/.venv ] ; then
echo "Venv already exists at that location"
else
    (
        cd $1;
        python3 -m venv .venv
        . .venv/bin/activate
        if [ -f requirements.txt ] ; then
        pip install -r requirements.txt 
        fi
    )
fi

echo "To start using this virtualenv, run the following command in your terminal \". $1/.venv/bin/activate\""