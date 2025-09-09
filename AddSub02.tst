// Test file 02 for AddSub.asm

load AddSub.asm,
output-file AddSub02.out,
compare-to AddSub02.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2 RAM[2]%D2.6.2 RAM[3]%D2.6.2;

set PC 0,
set RAM[0] 0,   // R0
set RAM[1] 7,   // R1
set RAM[2] 2,   // R2
set RAM[3] 12;  // R3
repeat 100 {
  ticktock;
}
set RAM[1] 7,
set RAM[2] 2,
set RAM[3] 12,
output;
