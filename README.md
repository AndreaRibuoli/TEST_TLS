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