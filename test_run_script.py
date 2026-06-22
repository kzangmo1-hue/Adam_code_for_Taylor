import sys
import pdb
#from pathlib import Path
#sys.path.insert(0, "../lib/")
#sys.path.insert(0, "./classes/")

sys.path.insert(0, "..\\lib\\")
sys.path.insert(0, "..\\classes\\")

import particle_runs as pr

position_string = sys.argv[1]
x,y,z = position_string.strip('()').replace(' ', '').split(',')
position = [int(x),int(y),int(z)]
velocities = pr.run_position(position,norbits=10)

# xx,yy,zz = pr.set_up_grid(nx=2,ny=1,nz=1,xmin=90,xmax=100,zmin=300,zmax=500)
#
# positions = list(zip(xx,yy,zz))
#
# for position in positions:
#     #for each position, run a set of velocities and save the data
#     velocities = pr.run_position(position,)
