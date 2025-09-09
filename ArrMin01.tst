// Test file 01 for ArrMin.asm

load ArrMin.asm,
output-file ArrMin01.out,
compare-to ArrMin01.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2 RAM[2]%D2.6.2 RAM[30]%D2.6.2 RAM[31]%D2.6.2 RAM[32]%D2.6.2;

set PC 0,
set RAM[0]  0,
set RAM[1]  30, // first element address
set RAM[2]  3,  // length
set RAM[30] 5,
set RAM[31] 7,
set RAM[32] 9;
repeat 300 {
  ticktock;
}
set RAM[1] 30,
set RAM[2] 3,
output;
