    .data
values:
    .hword 100, 200, 300, 400
buf:
    .skip 5

    .text
    .global _start
_start:
    LDR X0, =values
    // X1 stores the sum
    MOV X1, #0
    // X2 is the counter
    MOV X2, #4
loop:
    // Compare and branch on zero
    // means if X2 is zero, jump to 'done'
    CBZ X2, done
    // Load halfword pointed by X0 into W3,
    // and advance the pointer by 2 (because halfword = 2 bytes)
    LDRH W3, [X0], #2
    ADD X1, X1, X3 // sum = sum + value
    SUB X2, X2, #1 // counter = counter - 1
    // Unconditionally branch to 'loop'
    B loop
done:
    // Now the sum is in X1, and it is 4 digits.
    // Get each digit
    // 1000s first
    MOV X2, #1000
    UDIV X3, X1, X2 // now x3 contains the 1000s value
    MUL X4, X3, X2 // x4 = (1000s value) * 1000
    SUB X4, X1, X4 // x4 = total - x4, which is the remainder
    // 100s next
    MOV X2, #100
    UDIV X5, X4, X2 // x5 = x4 / 100, now x5 contains the 100s value
    MUL X6, X5, X2 // x6 = (100s value) * 100
    SUB X6, X4, X6 // x6 = total - x6, which is the remainder
    // 10s next
    MOV X2, #10
    UDIV X7, X6, X2 // x7 = x6 / 10, now x7 contains the 10s value
    MUL X8, X7, X2 // x8 = (10s value) * 10
    SUB X8, X6, X8 // x8 = total - x8, which is the remainder
    // Now ideally,
    // x3 = 1000s value
    // x5 = 100s value
    // x7 = 10s value
    // x8 = 1s value
    // Making them ASCII
    ADD X3, X3, #48
    ADD X5, X5, #48
    ADD X7, X7, #48
    ADD X8, X8, #48
    MOV X1, #10 // newline char
    // Store them in buf:
    LDR X0, =buf
    STRB W3, [X0]
    STRB W5, [X0, #1]
    STRB W7, [X0, #2]
    STRB W8, [X0, #3]
    STRB W1, [X0, #4]
    // Print
    MOV X0, #1
    LDR X1, =buf
    MOV X2, #5
    MOV X8, #64
    SVC #0
    // Exit
    MOV X0, #0
    MOV X8, #93
    SVC #0
