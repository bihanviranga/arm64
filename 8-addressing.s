    .data
arr:
    .byte 3, 7, 2, 8
buf:
    .skip 3

    .text
    .global _start
_start:
    LDR X0, =arr
    MOV X2, #4 // counter
    MOV X5, #0 // sum/accumulator
loop:
    // Load 1 byte to W1 from X0 and advance X0 by 1
    LDRB W1, [X0], #1
    // Update sum
    ADD X5, X5, X1
    // X2 = X2 - 1 and set flags
    // If X2 is 0, zero flag is set
    SUBS X2, X2, #1
    // If not zero, branch to beginning of loop
    B.NE loop

    // Now we get the digits of the sum,
    // convert them to ASCII,
    // and print
    MOV X0, #10
    UDIV X1, X5, X0 // X1 contains the tens digit
    MUL X2, X1, X0
    SUB X2, X5, X2 // X2 contains the ones digit
    ADD X1, X1, #48
    ADD X2, X2, #48
    MOV X3, #10
    LDR X4, =buf
    STRB W1, [X4], #1
    STRB W2, [X4], #1
    STRB W3, [X4]
    MOV X0, #1
    LDR X1, =buf
    MOV X2, #3
    MOV X8, #64
    SVC #0
    // Exit
    MOV X0, #0
    MOV X8, #93
    SVC #0
    
    
