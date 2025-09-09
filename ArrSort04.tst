load ArrSort.asm,
output-file ArrSort04.out,
compare-to ArrSort04.cmp,
output-list RAM[0]%D2.6.2 RAM[60]%D2.6.2 RAM[61]%D2.6.2 RAM[62]%D2.6.2;

set PC 0,
set RAM[0] 0,
set RAM[1] 60,
set RAM[2] 3,
set RAM[60] -1,
set RAM[61] 5,
set RAM[62] -3;
repeat 800 { ticktock; }
set RAM[1] 60,
set RAM[2] 3,
output;
