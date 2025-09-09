// Calculates R1 + R2 - R3 and stores the result in R0.
// (R0, R1, R2, R3 refer to RAM[0], RAM[1], RAM[2], and RAM[3], respectively.)

// Load R1 into D
@1
D=M

// Add R2
@2
D=D+M

// Subtract R3
@3
D=D-M

// Store result into R0
@0
M=D

// Infinite loop to stop program
(END)
@END
0;JMP
