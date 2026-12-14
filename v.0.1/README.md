Here, this is the first implementation of the TPU. I wouldn't call this a TPU yet, but rather as a simple "Matrix Multiplier". Still
the data flow through multiple PE(Processing Element), clocked operations, and much more to come.
This one here is just 4x4 matrix multiplier.

to run it, compile it in your terminal as: iverilog -g2012 -o <simulation name> Matrix_multiplier.sv TB_TPU.sv
Here is one testbench result I got:

Output Matrix:
-17	-27	-37	-47	
41	67	93	119	
-47	-71	-95	-119	
35	39	43	47	
PASS: Y[0][0] = -17
PASS: Y[0][1] = -27
PASS: Y[0][2] = -37
PASS: Y[0][3] = -47
PASS: Y[1][0] = 41
PASS: Y[1][1] = 67
PASS: Y[1][2] = 93
PASS: Y[1][3] = 119
PASS: Y[2][0] = -47
PASS: Y[2][1] = -71
PASS: Y[2][2] = -95
PASS: Y[2][3] = -119
PASS: Y[3][0] = 35
PASS: Y[3][1] = 39
PASS: Y[3][2] = 43
PASS: Y[3][3] = 47

========== TEST SUMMARY ==========
Passed: 16
Failed: 0
TB_TPU.sv:59: $finish called at 20 (1s)
