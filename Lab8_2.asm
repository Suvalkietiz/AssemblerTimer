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
 
;jeigu keisi Kint1 reiksme tai jis skaitysis kaip grubus laiko keitmias
; nes tai yra senasis budas. Jis labiau apvalinasi
 movlw d'1'
 movwf Kint1
 ; jeigu nori kuo tiksliau kesti laika, tai reiketu keisti 11
 Start1 movlw d'11'
    movwf TMR0
    Start2 btfss INTCON,2 ; tikrina persipildymo velevele
    goto Start2 ; grizta y patikrinima tol kol impulsai padidina TMR iki 256
    
    bcf INTCON,2
    decfsz Kint1,1
    goto Start1
    
    incf PORTB
    movlw d'1'
    movwf Kint1
    goto Start1
    
    END