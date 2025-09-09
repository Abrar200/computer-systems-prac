load ArrSort.asm,
output-file ArrSort02.out,
compare-to ArrSort02.cmp,
output-list RAM[0]%D2.6.2 RAM[40]%D2.6.2 RAM[41]%D2.6.2 RAM[42]%D2.6.2;

set PC 0,
set RAM[0] 0,
set RAM[1] 40,
set RAM[2] 3,
set RAM[40] 3,
set RAM[41] 2,
set RAM[42] 1;
repeat 600 { ticktock; }
set RAM[1] 40,
set RAM[2] 3,
output;
