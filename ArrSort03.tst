load ArrSort.asm,
output-file ArrSort03.out,
compare-to ArrSort03.cmp,
output-list RAM[0]%D2.6.2 RAM[50]%D2.6.2 RAM[51]%D2.6.2 RAM[52]%D2.6.2 RAM[53]%D2.6.2;

set PC 0,
set RAM[0] 0,
set RAM[1] 50,
set RAM[2] 4,
set RAM[50] 4,
set RAM[51] 1,
set RAM[52] 4,
set RAM[53] 2;
repeat 800 { ticktock; }
set RAM[1] 50,
set RAM[2] 4,
output;
