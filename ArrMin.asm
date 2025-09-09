// Finds the smallest element in the array of length R2 whose first element is at RAM[R1] and stores the result in R0.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)

// Initialize pointer to first element
@1
D=M        // D = R1
@ptr
M=D        // ptr = R1

// Load length into counter
@2
D=M
@len
M=D

// Load first element into min
@ptr
A=M
D=M
@min
M=D

// Decrement length (we already used first element)
@len
M=M-1

// Loop through rest of array
(LOOP)
    @len
    D=M
    @END
    D;JEQ        // if len == 0 goto END

    // Move pointer to next element
    @ptr
    M=M+1

    // Load current element
    A=M
    D=M

    // Compare with min
    @min
    D=D-M        // D = current - min
    @SKIP
    D;JGE        // if current >= min, skip update

    // If smaller, update min
    @ptr
    A=M
    D=M
    @min
    M=D

(SKIP)
    // Decrement len
    @len
    M=M-1

    @LOOP
    0;JMP

// Store result in R0
(END)
    @min
    D=M
    @0
    M=D

// Infinite loop
(HALT)
    @HALT
    0;JMP
