; m3 keicia dazni, m2 keicia mirksejimo forma 0101..
    list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
    Var1 EQU 0Ch
    Var2 EQU 0Dh
    Var3 EQU 0Eh
    Var4 EQU 0Fh
    ORG 0x000
    
    clrf PORTA
    clrf PORTB
    bsf STATUS, 5
    movlw b'00000000'
    movwf TRISB
    movlw b'11111'
    movwf TRISA
    
    bcf STATUS, 5
    
    Start movlw b'00000'
    movwf PORTA
    movlw b'11111111'
    btfsc PORTA,1
    movlw b'10101010'
    movwf PORTB
    
    movlw d'50'
    movwf Var1
    
    Cycle1 call tenms
    btfsc PORTA,0
    call tenms
    decfsz Var1,1
    goto Cycle1
    movlw b'00000000'
    btfsc PORTA,1
    movlw b'01010101'
    movwf PORTB
    movlw b'11111'
    movwf PORTA
    
    movlw d'50'
    movwf Var2
    
    Cycle2 call tenms
    btfsc PORTA,0
    call tenms
    decfsz Var2,1
    goto Cycle2
    
    goto Start
    
    
    
    tenms
    movlw d'13'
    movwf Var4
    Cycle decfsz Var3,1
    goto Cycle
    decfsz Var4,1
    goto Cycle
    return
    END
    