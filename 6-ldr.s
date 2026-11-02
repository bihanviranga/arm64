    .data
val_a:
    .quad 25
val_b:
    .quad 17
buf:
    .skip 3

    .text
    .global _start
_start:
    // Load val_a's address into X0
    LDR X0, =val_a
    // Load the value pointed by X0 to X0
    LDR X0, [X0]
    // Same with val_b
    LDR X1, =val_b
    LDR X1, [X1]
    // Now X1 = 25
    // Now X2 = 17
    // Add them
    ADD X0, X0, X1
    // Now X0 = 42
    // Get the tens and ones digits
    MOV X1, #10
    // Now X1 = 10
    UDIV X2, X0, X1
    // Which means X2 = 42 / 10 = 4
    MUL X3, X2, X1
    // Which means X3 = 4 * 10 = 40
    SUB X3, X0, X3
    // Which means X3 = 42 - 40 = 2
    // Convert them to ASCII:
    ADD X0, X2, #48
    ADD X1, X3, #48
    MOV X2, #10 // \n character
    // Store these in buf:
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
    
