.model small            ; Use small memory model (one code + one data segment)
.stack 100h             ; Allocate 256 bytes for stack

.data                   ; Start of data section

msg1 db "Enter first number: $"        ; First message to display
msg2 db 13,10,"Enter second number: $" ; Move to next line then show message
result_msg db 13,10,"Sum is: $"        ; Move to next line then show result text

.code                   ; Start of code section

main:                   ; Program entry point

    mov ax, @data       ; Load address of data segment into AX
    mov ds, ax          ; Move that address into DS (initialize data segment)

    ; ---- Display first message ----
    mov dx, offset msg1 ; Load address of msg1 into DX
    mov ah, 09h         ; DOS function 09h = display string
    int 21h             ; Call DOS interrupt to print string

    ; ---- Take first input ----
    mov ah, 01h         ; DOS function 01h = read character from keyboard
    int 21h             ; Wait for user input (stored in AL)
    sub al, 30h         ; Convert ASCII character to number (e.g., '5' ? 5)
    mov bl, al          ; Store first number in BL register

    ; ---- Display second message ----
    mov dx, offset msg2 ; Load address of second message
    mov ah, 09h         ; Function 09h = display string
    int 21h             ; Print message

    ; ---- Take second input ----
    mov ah, 01h         ; Function 01h = read character
    int 21h             ; User enters second number (stored in AL)
    sub al, 30h         ; Convert ASCII to numeric value

    ; ---- Add the two numbers ----
    add al, bl          ; AL = AL + BL (second number + first number)

    add al, 30h         ; Convert numeric result back to ASCII

    ; ---- Display result message ----
    mov dx, offset result_msg ; Load address of result text
    mov ah, 09h               ; Function 09h = display string
    int 21h                   ; Print "Sum is: "

    ; ---- Display final result ----
    mov dl, al          ; Move result character into DL
    mov ah, 02h         ; Function 02h = display single character
    int 21h             ; Print the result

    ; ---- Exit program ----
    mov ah, 4Ch         ; Function 4Ch = terminate program
    int 21h             ; Return control to DOS

end main                ; End of program