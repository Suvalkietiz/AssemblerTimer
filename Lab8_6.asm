;====================================================================
; Laboratorinis darbas Nr. 8 (B dalis)
; Programa: Generatorius ir laiko skai?iavimo programa su pertrauktimi
; Mikrovaldiklis: PIC16F84A
; Kvarcinio rezonatoriaus da?nis: 4 MHz
;====================================================================

    LIST   p=16F84A
    #INCLUDE <p16F84a.inc>
    __CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF

;********************** Kintamieji *************************
Wreg  EQU 0Ch    ; Registras W registro turiniui i?saugoti
Stat  EQU 0Dh    ; Registras STATUS registro turiniui i?saugoti
Kint1 EQU 0Eh    ; Registras pertrauk?i? skaitikliui (16 kart?)
Kint2 EQU 0Fh    ; Registras pagrindin?s programos v?linimo ciklui
Kint3 EQU 10h    ; Registras pagrindin?s programos v?linimo ciklui
;**********************************************************

    ORG 0x000            ; Pradinis programos adresas po Reset
    goto Pagrindineprogr

;********** Pertraukties programa laikui skai?iuoti ***********
    ORG 0x004            ; Pertraukties vektoriaus adresas
    movwf  Wreg          ; I?saugoti W registro turin?
    movf   STATUS, 0     ; Perkelti STATUS registro turin? ? W
    movwf  Stat          ; I?saugoti STATUS registro turin?

    bcf    INTCON, 2     ; I?valyti pertraukties po?ymio bit? T0IF (INTCON, 2)

    decfsz Kint1, 1      ; Atimti 1 i? Kint1; kai Kint1 = 0, per?okti goto Ten
    goto   Ten           ; Jei Kint1 != 0, pereiti prie ?ym?s Ten

    movlw  d'8'         ; ?kelti 16 ? W registr?
    movwf  Kint1         ; Atnaujinti Kint1 reik?m? (16)
    decf   PORTB, 1      ; Padidinti PORTB registro turin? vienetu (sekund?i? skaitiklis)

Ten:
    ;KEITIMAS
    movlw  d'158'         ; ?kelti pradin? TMR0 skai?i? (12)
    movwf  TMR0
    movf   Stat, 0       ; Atkurti STATUS registro turin?
    movwf  STATUS
    movf   Wreg, 0       ; Atkurti W registro turin?
    retfie               ; Gr??ti i? pertraukties ? pagrindin? program?
;*******************************************************

Pagrindineprogr:
    clrf   PORTA         ; I?valyti PORTA registr?
    clrf   PORTB         ; I?valyti PORTB registr?
    movlw d'255'
    movwf PORTB

    bsf    STATUS, 5     ; Pereiti ? 1 duomen? atminties bank?
    movlw  b'00000000'
    movwf  TRISB         ; Nustatyti B prievado i?vadus duomenims i?vesti
    movlw  b'00000'
    movwf  TRISA         ; Nustatyti A prievado i?vadus duomenims i?vesti
    bcf    STATUS, 5     ; Gr??ti ? 0 duomen? atminties bank?
    ;KEITIMAS
    movlw  d'158'         ; TMR0 pradin? vert?
    movwf  TMR0
    movlw  d'8'         ; Pradinis pertrauk?i? skaitiklis Kint1 = 16
    movwf  Kint1

    clrf   INTCON        ; I?valyti INTCON registr?
    bsf    STATUS, 5     ; Pereiti ? 1 bank?
    movlw  b'11000111'   ; T0CS=0 (laikmatis), PSA=0 (daliklis TMR0), PS2-PS0=111 (1:256)
    movwf  OPTION_REG
    bcf    STATUS, 5     ; Gr??ti ? 0 bank?

    bsf    INTCON, T0IE  ; Leisti pertraukt?, persipild?ius TMR0 registrui
    bsf    INTCON, GIE   ; Leisti visas pertrauktis

;**************** ?emo da?nio impuls? generatorius ***********
Start:
    movlw  b'01110'      ; ?jungti RA1-RA3 prievado i?vadus
    movwf  PORTA
Ciklas1:
    decfsz Kint2, 1
    goto   Ciklas1
    decfsz Kint3, 1
    goto   Ciklas1

    movlw  b'00000'      ; I?jungti RA1-RA3 prievado i?vadus
    movwf  PORTA
Ciklas2:
    decfsz Kint2, 1
    goto   Ciklas2
    decfsz Kint3, 1
    goto   Ciklas2

    goto   Start         ; Cikli?kai kartoti generatoriaus darb?

    END                  ; Programos pabaiga