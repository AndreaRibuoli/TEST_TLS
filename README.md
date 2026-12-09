<style>
  @media print {
    @page {
      size: landscape;
    }
  }
  pre, code {
  font-size: 10px;
  line-height: 1.4;
</style>
# TEST_TLS
Utility testing DCM configuration for secure communication using GSK APIs and ILE CL 

### Installation

```
WOPASE/INSTALL REPO_OWNER(AndreaRibuoli) REPOSITORY(TEST_TLS)
```

### Usage

```
TEST_TLS/TEST_TLS SITO('www.andrearibuoli.it')
```

When properly configured you will have:

```
Subject   : CN=*.andrearibuoli.it
Issuer    : CN=Actalis Domain Validated TLS Server RSA CA 2025, O=Actalis S.p.A., L=Ponte San Pietro, ST=Bergamo, C=IT
Valid From: 2026/09/20 05:43:17
Valid To  : 2027/04/07 05:43:16
AIA Locat : http://ocsp15.actalis.it/va/tls-subca-rsa-dv-2025
AIA Locat : http://cacert.actalis.it/certs/tls-subca-rsa-dv-2025
```

### Errors

The error messages returned will guide in fixing the current configuration to access a secure web site from IBM i.

### Have I really enabled TLSV1.3 ?

It may be useful to know that by tracing the LIC internals (**TRCINT**) related to System Sockets and SSL/TLS 
(`TRCTYPE(*SCKSSL)`) 

```
TRCINT SET(*ON) TRCTBL('SSL-1700x') TRCTYPE(*SCKSSL) SLTTRCPNT((17000 17009))
TEST_TLS/TEST_TLS SITO('www.andrearibuoli.it')
TRCINT SET(*OFF) TRCTBL('SSL-1700x') OUTPUT(*PRINT)
TRCINT SET(*END) TRCTBL('SSL-1700x')
```

we can verify \-in the printout generated\- if the handshaking occurred at TLS 1.3 and which cypher was agreed: 

```
      *** LIC TRACE DUMP OUTPUT ***                                                                 09/12/26  15:52:03   PAGE  
 SOCKETS              IDENTIFIER : SC£17005                         TIME 09/12/26  15:51:43.894436   TDE£ 0000000009FE         
  £1    (   21)    +0000   C3D6D5D5C5C3E3C9  D6D540D7D9D6D7C5   D9E3C9C5E2                         *CONNECTION PROPERTIES      
  £2    (    7)    +0000   E3D3E2E5F14BF3                                                          *TLSV1.3                    
  £3    (   22)    +0000   E3D3E26DC1C5E26D  F1F2F86DC7C3D46D   E2C8C1F2F5F6                       *TLS_AES_128_GCM_SHA256     
  £4    (   10)    +0000   D3D6C3C1D340D7D6  D9E3                                                  *LOCAL PORT                 
  £5    (    5)    +0000   F2F3F5F5F1                                                              *23551                      
  £6    (   16)    +0000   D3D6C3C1D340C9D7  40C1C4C4D9C5E2E2                                      *LOCAL IP ADDRESS           
  £7    (   13)    +0000   F1F9F24BF1F6F84B  F14BF1F6F4                                            *192.168.1.164              
  £8    (   11)    +0000   D9C5D4D6E3C540D7  D6D9E3                                                *REMOTE PORT                
  £9    (    3)    +0000   F4F4F3                                                                  *443                        
  £10   (   17)    +0000   D9C5D4D6E3C540C9  D740C1C4C4D9C5E2   E2                                 *REMOTE IP ADDRESS          
  £11   (   13)    +0000   F8F94BF4F64BF1F0  F74BF2F3F8                                            *89.46.107.238              
  £12   (   26)    +0000   D8D7F0E9E2D7E6D7  4040D8E2C5C3D6C6   D9404040F4F3F1F3  F9F6             *QP0ZSPWP  QSECOFR   431396 
```