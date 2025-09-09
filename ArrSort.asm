// Sorts the array of length R2 whose first element is at RAM[R1] in ascending order in place. Sets R0 to True (-1) when complete.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)

// --- Initialize ---
@R1
D=M
@base
M=D        // base = R1

@R2
D=M
@len
M=D        // len = R2


// i = 0
@0
D=A
@i
M=D

(OUTER_LOOP)
    // if i >= len-1 goto DONE
    @len
    D=M
    @i
    D=D-M-1    // D = len - 1 - i
    @DONE
    D;JLE      // if i >= len-1 done

    // minIndex = i
    @i
    D=M
    @minIndex
    M=D

    // j = i+1
    @i
    D=M+1
    @j
    M=D

(INNER_LOOP)
    // if j >= len goto AFTER_INNER
    @len
    D=M
    @j
    D=D-M
    @AFTER_INNER
    D;JLE

    // Load arr[j] into D
    @base
    D=M
    @j
    A=D+M
    D=M         // D = arr[j]

    // Compare with arr[minIndex]
    @base
    A=M
    @minIndex
    A=A+M
    D=D-M       // D = arr[j] - arr[minIndex]

    @SKIP_MIN
    D;JGE       // if arr[j] >= arr[minIndex], skip

    // Update minIndex = j
    @j
    D=M
    @minIndex
    M=D

(SKIP_MIN)
    // j++
    @j
    M=M+1
    @INNER_LOOP
    0;JMP

(AFTER_INNER)
    // Swap arr[i] and arr[minIndex] if different

    // if i == minIndex skip swap
    @i
    D=M
    @minIndex
    D=D-M
    @SKIP_SWAP
    D;JEQ

    // temp = arr[i]
    @base
    D=M
    @i
    A=D+M
    D=M
    @temp
    M=D

    // arr[i] = arr[minIndex]
    @base
    D=M
    @minIndex
    A=D+M
    D=M
    @base
    A=M
    @i
    A=A+M
    M=D

    // arr[minIndex] = temp
    @temp
    D=M
    @base
    A=M
    @minIndex
    A=A+M
    M=D

(SKIP_SWAP)
    // i++
    @i
    M=M+1
    @OUTER_LOOP
    0;JMP

(DONE)
    // set R0 = -1 (True)
    @R0
    M=-1

(HALT)
    @HALT
    0;JMP


// --- Variables ---
(base)      // base address of array
(len)       // length of array
(i)         // outer loop index
(j)         // inner loop index
(minIndex)  // current min index
(temp)      // for swapping
