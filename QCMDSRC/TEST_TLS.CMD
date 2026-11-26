             CMD        PROMPT('Diagnostico Connessione TLS')
PARM       KWD(SITO) TYPE(*CHAR) LEN(49) +
           PROMPT('Sito da raggiungere') MIN(1)            
PARM       KWD(PORTA) TYPE(*UINT2) DFT(443) PROMPT('Porta')  
                           