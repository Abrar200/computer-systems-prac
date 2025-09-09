// Test file 01 for Abs.asm

load Abs.asm,
output-file Abs01.out,
compare-to Abs01.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2;

set PC 0,
set RAM[0] 0,   // R0
set RAM[1] 7;   // R1
repeat 100 {
  ticktock;
}
set RAM[1] 7,
output;
