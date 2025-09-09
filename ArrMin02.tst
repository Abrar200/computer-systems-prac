// Test file 02 for ArrMin.asm

load ArrMin.asm,
output-file ArrMin02.out,
compare-to ArrMin02.cmp,
output-list RAM[0]%D2.6.2 RAM[1]%D2.6.2 RAM[2]%D2.6.2 RAM[40]%D2.6.2 RAM[41]%D2.6.2 RAM[42]%D2.6.2 RAM[43]%D2.6.2;

set PC 0,
set RAM[0]  0,
set RAM[1]  40,
set RAM[2]  4,
set RAM[40] 9,
set RAM[41] 3,
set RAM[42] 6,
set RAM[43] 8;
repeat 300 {
  ticktock;
}
set RAM[1] 40,
set RAM[2] 4,
output;
