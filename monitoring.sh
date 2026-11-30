#!/bin/bash
if [[ -n $(pgrep -x test.sh) ]]; then
http_status=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 -m 10 [https://test.com/monitoring/test/api]
(https://test.com/monitoring/test/api))
  if [[ $http_status == "000" ]]; then
    status="API is unreachable"
  elif [[ $http_status -eq 200 ]]; then
    status="API is up"
  else
    status="API is down (HTTP: $http_status)"
  fi
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $status" >> /var/log/monitoring.log
fi
