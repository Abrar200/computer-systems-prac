// Test file 01 for AddSub.asm

load AddSub.asm,
output-file AddSub01.out,
compare-to AddSub01.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2 RAM[2]%D2.6.2 RAM[3]%D2.6.2;

set PC 0,
set RAM[0] 0,  // R0
set RAM[1] 10, // R1
set RAM[2] 5,  // R2
set RAM[3] 3;  // R3
repeat 100 {
  ticktock;
}
set RAM[1] 10,
set RAM[2] 5,
set RAM[3] 3,
output;
