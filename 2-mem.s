    .data
buf:
    // this reserves 3 bytes of data in memory
    .skip 3

    .text
    .global _start
_start:
    // Load ASCII 'H' (72) into X0
    // W0 means the lower half (32 bits) of the X0 register
    MOV W0, #72
    // Load ASCII 'i' (105) into X1
    MOV W1, #105
    // Load the address of buf into X2
    LDR X2, =buf
    // Store H and i into buf using STRB - which means Store Register Byte
    // STRB Wt, [Xn] means:
    // Wt: source register (only the lowest 8 bits are stored)
    // Xn: register containing the memory address
    // Square brackets mean memory access using the address in the register
    // Square bracket with #1 means memory + 1
    STRB W0, [X2]
    STRB W1, [X2, #1]
    // Store newline (10) into buf+2
    MOV W3, #10
    STRB W3, [X2, #2]

    // Print buf
    MOV X0, #1
    LDR X1, =buf
    MOV X2, #3
    MOV X8, #64
    SVC #0

    // Exit
    MOV X0, #0
    MOV X8, #93
    SVC #0
    
