#!/bin/bash
numclients=$3
ip=$1
port=$2
sleep 1
g++ client10.cpp -o submit

      for ((i=1; i<=$numclients; i++)); do        
            ./submit new $ip:$port test.cpp &
      done
      
      for ((i=1; i<=$numclients; i++)); do
            ./submit status $ip:$port $i &
      done 
      
      for ((i=1; i<=$numclients; i++)); do
            ./submit status $ip:$port $i >> Analysis/req_id_$i.txt &
      done 
      
      wait

rm submit

echo "DONEEEE"
