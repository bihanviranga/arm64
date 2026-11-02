    .data
buf:
    .skip 3

    .text
    .global _start
_start:
    // GOAL: calculate and print 12 - 37
    MOV X0, #12
    MOV X1, #37
    // X2 = X0 - X1
    SUB X2, X0, X1
    // Check if result is positive
    CMP X2, #0
    // If true, jump to the 'positive' label
    B.GE positive
    // If false, negate it to get the absolute value
    // X2 = -(-25) = 25
    NEG X2, X2
    // The positive label from before:
positive:
    // Convert 25 to ASCII
    MOV X0, X2 // x0 = 25
    MOV X1, #10 // x1 = 10
    UDIV X2, X0, X1 // x2 = 25 / 10 = 2 (the tens digit)
    MUL X3, X2, X1 // x3 = 2 * 10 = 20
    SUB X3, X0, X3 // x3 = 25 - 20 = 5 (the ones digit)
    ADD X0, X2, #48 // x0 = '2'
    ADD X1, X3, #48 // x1 = '5'
    MOV X2, #10 // x2 = '\n'
    // Load to buf
    LDR X3, =buf
    STRB W0, [X3]
    STRB W1, [X3, #1]
    STRB W2, [X3, #2]
    // Print
    MOV X0, #1
    LDR X1, =buf
    MOV X2, #3
    MOV X8, #64
    SVC #0
    // Exit
    MOV X0, #0
    MOV X8, #93
    SVC #0
    
