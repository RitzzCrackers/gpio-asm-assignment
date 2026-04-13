.syntax unified
.cpu cortex-m0plus
.thumb

.global main
.func main
.thumb_func

.data
.balign 4

gpio_oe:    .word   0xd0000024
gpio_on:    .word   0xd0000014
gpio_off:   .word   0xd0000018
gpio_in:    .word   0xd0000004

delay1000:  .word   1000
delay100:   .word   100

.text
.balign 4

main:
    movs    r0, #26
    bl      gpio_init
    movs    r0, #27
    bl      gpio_init
    movs    r0, #28
    bl      gpio_init
    movs    r0, #29
    bl      gpio_init

    movs    r0, #4
    bl      gpio_init

    ldr     r1, =gpio_oe
    ldr     r1, [r1]
    movs    r0, #15
    lsls    r0, r0, #26
    str     r0, [r1]

main_loop:
wait_press:
    ldr     r1, =gpio_in
    ldr     r1, [r1]
    ldr     r0, [r1]
    lsrs    r0, r0, #4
    movs    r2, #1
    ands    r0, r2
    cmp     r0, #1
    bne     wait_press

    ldr     r0, =delay100
    ldr     r0, [r0]
    bl      sleep_ms

    movs    r0, #3
    bl      display_digit
    ldr     r0, =delay1000
    ldr     r0, [r0]
    bl      sleep_ms
    bl      clear_leds
    ldr     r0, =delay100
    ldr     r0, [r0]
    bl      sleep_ms

    movs    r0, #7
    bl      display_digit
    ldr     r0, =delay1000
    ldr     r0, [r0]
    bl      sleep_ms
    bl      clear_leds
    ldr     r0, =delay100
    ldr     r0, [r0]
    bl      sleep_ms

    movs    r0, #0
    bl      display_digit
    ldr     r0, =delay1000
    ldr     r0, [r0]
    bl      sleep_ms
    bl      clear_leds

wait_release:
    ldr     r1, =gpio_in
    ldr     r1, [r1]
    ldr     r0, [r1]
    lsrs    r0, r0, #4
    movs    r2, #1
    ands    r0, r2
    cmp     r0, #0
    bne     wait_release

    b       main_loop

display_digit:
    push    {r1-r4, lr}

    mov     r4, r0
    bl      clear_leds

    mov     r0, r4
    movs    r2, #1
    ands    r0, r2
    cmp     r0, #0
    beq     check_bit1
    movs    r0, #1
    lsls    r0, r0, #26
    ldr     r1, =gpio_on
    ldr     r1, [r1]
    str     r0, [r1]

check_bit1:
    mov     r0, r4
    lsrs    r0, r0, #1
    movs    r2, #1
    ands    r0, r2
    cmp     r0, #0
    beq     check_bit2
    movs    r0, #1
    lsls    r0, r0, #27
    ldr     r1, =gpio_on
    ldr     r1, [r1]
    str     r0, [r1]

check_bit2:
    mov     r0, r4
    lsrs    r0, r0, #2
    movs    r2, #1
    ands    r0, r2
    cmp     r0, #0
    beq     check_bit3
    movs    r0, #1
    lsls    r0, r0, #28
    ldr     r1, =gpio_on
    ldr     r1, [r1]
    str     r0, [r1]

check_bit3:
    mov     r0, r4
    lsrs    r0, r0, #3
    movs    r2, #1
    ands    r0, r2
    cmp     r0, #0
    beq     display_done
    movs    r0, #1
    lsls    r0, r0, #29
    ldr     r1, =gpio_on
    ldr     r1, [r1]
    str     r0, [r1]

display_done:
    pop     {r1-r4, pc}

clear_leds:
    push    {r0-r1, lr}

    movs    r0, #15
    lsls    r0, r0, #26
    ldr     r1, =gpio_off
    ldr     r1, [r1]
    str     r0, [r1]

    pop     {r0-r1, pc}