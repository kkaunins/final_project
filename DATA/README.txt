The dataset recorded by Igor (dataset_raw) had a couple of Issue that my Claude (Alessandro) tried to fix creating dataset_converted:

1) ax and gx headers were probl swapped bc ax looked like gyro measurement and gx looked like 1g as in gravity acceleration.
If the swap turns out to be wrong, rerun the script in dataset_tools  with --no-swap --force.

2) data looked already filtered

3) freq was 104Hz precisely as the IMU should operate instead of the 102Hz measured. 

standard format:
<session>/<gesture>/<gesture>_NNN.csv with columns time,seq,gx,gy,gz,ax,ay,az