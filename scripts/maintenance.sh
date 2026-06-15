#!/bin/bash

echo "Health Check $(date)" \
>> /var/log/infra-demo/maintenance.log

curl -I localhost \
>> /var/log/infra-demo/maintenance.log
