// Test file 05 for ArrMin.asm

load ArrMin.asm,
output-file ArrMin05.out,
compare-to ArrMin05.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2 RAM[2]%D2.6.2 RAM[70]%D2.6.2 RAM[71]%D2.6.2 RAM[72]%D2.6.2 RAM[73]%D2.6.2;

set PC 0,
set RAM[0]  0,
set RAM[1]  70,
set RAM[2]  4,
set RAM[70] -5,
set RAM[71] -10,
set RAM[72] 0,
set RAM[73] 8;
repeat 400 {
  ticktock;
}
set RAM[1] 70,
set RAM[2] 4,
output;
