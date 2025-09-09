load ArrSort.asm,
output-file ArrSort05.out,
compare-to ArrSort05.cmp,
output-list RAM[0]%D2.6.2 RAM[70]%D2.6.2;

set PC 0,
set RAM[0] 0,
set RAM[1] 70,
set RAM[2] 1,
set RAM[70] 7;
repeat 400 { ticktock; }
set RAM[1] 70,
set RAM[2] 1,
output;
