#!/bin/bash

 
cd $SCRATCH
module load 'python3/intel_3.6.3'
python3 generate_position_list.py
i=1
numlines=$(grep -c '' position_list.txt)
numlines=$(( $numlines + 1 ))

#number of nodes requested (not cores)
##SBATCH -N 1  
#memory location
#SBATCH -p RM-shared
#wall time minimum (job will be killed after this much time)
#SBATCH -t 00:05:00 
#how many tasks per node -- should match num_positions/num_nodes
##SBATCH --ntasks-per-node 2  

#SBATCH --qos=test   
#SBATCH --ntasks="$numlines"
#SBATCH --mail-type=ALL

while [ $i -lt $numlines ]
do
    position="$(echo `head -$i position_list.txt | tail -1`)"
    echo $position
    numactl -C +$i python3 test_run_script.py $position &
    let i=i+1
done

wait # IMPORTANT: wait for all to finish or get killed
