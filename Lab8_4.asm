;PORTB b mirksi 5hz 50/50
list p=16F84A
#include <p16F84A.inc>
__CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
 Kint1 EQU 0Ch
 ORG 0x000
 clrf PORTA
 clrf PORTB
 
 bsf STATUS,5
 movlw b'00000000'
 movwf TRISB
 movlw b'00000'
 movwf TRISA
 movlw b'00000111'
 movwf OPTION_REG
 bcf STATUS,5
 

 movlw d'1'
 movwf Kint1
 
 Start1 movlw d'180'
    movwf TMR0
     ; jei cia ikelsiu 10 nop'u tai programos vykdymas pailges:
    ; programa veiks 10 mikrosekundziu ilgiau
    Start2 btfss INTCON,2
    goto Start2
    
    bcf INTCON,2
    decfsz Kint1,1
    goto Start1
    
    movlw d'1'
    addwf PORTB, f
    btfsc STATUS, C
    incf PORTA
    
    movlw d'1'
    movwf Kint1
    goto Start1
    
    END
    ;btfss status c
    
; 3 uzduotyje incf reik pakeisti y addwf nes tik jis padaro carry bit 1,
; tuo tarpu incf keicia tik zero bita.
; tada kai pakeisi incf y addwf galesi tikrinti kada carry bit (c) yra 1
; kai jis 1 tai reiskia kad portB visas dega. tada prie portA pridesi viena
; ir uzdegsi PORTA
    
    
    