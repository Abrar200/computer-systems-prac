// Calculates the absolute value of R1 and stores the result in R0.
// (R0, R1 refer to RAM[0], and RAM[1], respectively.)

// Load R1 into D
@1
D=M

// If R1 >= 0, jump to STORE
@STORE
D;JGE

// Else (R1 < 0), negate R1: D = -R1
D=-D

// STORE: Save result into R0
(STORE)
@0
M=D

// Infinite loop to stop program
(END)
@END
0;JMP
