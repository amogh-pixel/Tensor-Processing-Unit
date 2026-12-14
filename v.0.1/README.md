Here, this is the first implementation of the TPU. I wouldn't call this a TPU yet, but rather as a simple "Matrix Multiplier". Still
the data flow through multiple PE(Processing Element), clocked operations, and much more to come.
This one here is just 4x4 matrix multiplier.

to run it, compile it in your terminal as: iverilog -g2012 -o <simulation name> Matrix_multiplier.sv TB_TPU.sv
Here is one testbench result I got:


<img width="480" height="530" alt="image" src="https://github.com/user-attachments/assets/ba7c5cfa-79a3-4936-b1c1-346e298b1a45" />
