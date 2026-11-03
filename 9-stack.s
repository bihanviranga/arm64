    .data
buf:
    .skip 3

    .text
    .global _start
_start:
    // Store 10 and 20 into X0 and X1
    MOV X0, #10
    MOV X1, #20
    // Push X0 and X1 onto stack
    STP X0, X1, [SP, #-16]!
    // Pop them into X2 and X3
    LDP X2, X3, [SP], #16
    // Add X2 and X3
    ADD X0, X2, X3
    // Convert to ASCII and print
    MOV X1, #10
    UDIV X2, X0, X1 // X2 holds tens digit
    MUL X3, X2, X1
    SUB X3, X0, X3 // X3 holds ones digit
    ADD X0, X2, #48
    ADD X1, X3, #48
    MOV X2, #10
    LDR X3, =buf
    STRB W0, [X3], #1
    STRB W1, [X3], #1
    STRB W2, [X3]
    MOV X0, #1
    LDR X1, =buf
    MOV X2, #3
    MOV X8, #64
    SVC #0
    // Exit
    MOV X0, #0
    MOV X8, #93
    SVC #0
