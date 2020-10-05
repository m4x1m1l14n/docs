# Excalibur Architecture

Tu by som chcel spísať celú architektúru Excalibru.
Ak by sa niečo niekomu nezdalo, alebo si myslí, že sa to takto nedá, kričte!
Veci, ktoré sú jasné a odkazy na iné linky píšem už po anglicky, to na čom sa ešte budeme [dohadovať](#diskusia) je po slovensky.

---
### Components
#### Client
Client je hocičo, čo dokáže držať nejaký stav a prevádzať základné kryptografické operácie (sign, verify).
V našom prípade to bude asi:
- Windows Client
- Dashboard

Teoreticky to môže byť rozšírené na WebSDK, Samba, Guacamole, RDP proxy, TRESK, ...

#### Facade
Integruje AD.

#### Token
Smartphone IOS/Android.

---

### List of ports, links and services
 - [Proxy wiki](services/README.md#proxy)

---

### External interfaces
Tu budú všetky možnosti ako komunikovať s Excalibur serverom.
Všetky z nich budú `router`, keďže predpokládame, že bude viac inštancií externého clienta, aj `servisu`, s ktorým bude komunikovať.
Čiže komunikácia `n:m`, kde `n` je počet externých klientov a `m` je počet servisov daného typu.

##### **Dôležité!**
Je veľmi dôležité sa dohodnúť natom, ktorý komponent čo môže a ako ich budeme zabezpečovať.
Nezabezpečené/slabo zabezpečené API je najľahší spôsob ako narušiť bezpečnosť.
Už nerobíme Proof of Concepts, robíme systém, ktorý bude reálne strážiť milióny €, musíme to spraviť dobre, aj keď to bude veľa práce a občas to bude pre nás, vývojárov nepríjemné.

#### Facade Router
#### Token Router
#### Client Router
- Tu patrí aj Dashboard(WebSDK, static files, …), každé volanie musí byť zabezpečené.
#### Private API Router 
 - API volania, ktoré musia byť zabezpečené(napr. JWT token).
 - Použité napr. na získanie statických súborov, alebo iných informácii prihláseného užívateľa.
#### Public API Router 
 - Jediný nezabezpečený externý komponent.
 - `/ping`, ...

**Žiadny iný spôsob ako volať komponenty Excalibur-u by nemal byť možný!**

---

### Inter-Service Communication
Tu môžme dať všetky servisy a popísať, ktoré môžu komunikovať ským.

#### Service Router

#### DB Service
 - Všetky volania databázy by mali ísť výhradne cez tento servis.
 Ostatné servisy by nemali mať prístup k `db connectoru`. 
 - Metódy by mali byť všeobecné, aby boli znovupoužiteľné.
 - Všeobecnosť metód zabezpečí aj menej chýb, keďže je ľahšie otestovať pár funkcií, ktoré budú používať všetci.
 - Ak požadovaná metóda neexistuje je samozrejme možné ju dopísať priamo do tohto servisu.
 ##### Repository
  - [Repository](https://martinfowler.com/eaaCatalog/repository.html) je návrhový vzor, ktorý vytvára abstrakciu nad volaniami databáze.
  - Servis, ktorý volá repository nemusí vedieť aká DB sa používa, ako sa vytvára connector a podobne.
  
#### **CORE**
 - Veľmi hrubý náčrt volaní **core** servisu sú v súbore [core.dart](core.dart).
 Je to písané v Dart-e, ale berte to ako pseudokód.

---

# Excalibur actions
## User Initiated Actions
### Security Actions
 - Registration (who: user)
 - Authorize (who: user, where: client) -- where is some client (token is also client, because show password)
 - Verify (who: user, whom: user, on what: securityAction) -- Who verified whom on which [security action](#security-actions)
 
#### Common subactions
 - set factors
 - policies?

### LoggedIn Actions (who) 
These actions do not need authorization if the user is already logged in:
 - terminate_session
 - lock_session
 - fetch_logs
 - play_session_recording
 - basically all Dashboard actions
 - set home geofence -- from token

### Public Actions
Should be read-only and no authentication is necessary:
 - ping?

## System initiated actions
Any component (service) can listen to these actions:
 - user logged out (client, server - SSO)
 - user logged in (client, server)
 - user changed password (facade)
 - new user discovered (facade)
 - new target discovered (facade)
 - target no longer available (server)
 - get QR (client, token - verify)

Iba užívateľ vyvolá akciu, žiadna akcia v Excalibur-e sa nestane bez toho, aby užívateľ niečo stlačil/napísal, išiel na nejakú IP, ...
Každá akcia by mala byť autorizovaná.

***Akcie podľa komponentov (ktorý komponent má aké práva)***:

### Client
 - Get QR / Send push
 - Login (Reconstruct credentials)
 - Register
 - Lock / Logout
 
### Token
 - Get QR (Verification) / Send push
 - Authorize - Registration / Login / Verification QR or push notification
 - Login (Show password == Reconstruct credentials)
 - Set Home Geofences (2?)
 - Reset PIN
 - Fingerprint / Face unlock changes

### Facade
 - Authorize - súčasť authorize flowu
 - User / Resource discovery
 - Password change
 - ...
 
### Public API
 - `ping`
 - ...

***List of actions***:
 ### Registration 
  - Account/user registration
  - Token registration
 ### Get QR / Send push
  - Only Client and Token can obtain QR or send a push notification
 ### Login 
  - Only Client and Token should be able to reconstruct credentials.
 ### Authorize
  - Authorize some action by providing factors (FP/Face, PIN, location, ...) 
  - Can be invoked by scanning QR code or receiving push notification.

---

### Services
 - Information about concrete service can be found here: [Services](services/README.md)


---

### QR codes
#### Types
 - Registration QR
 - Authentication QR
 - Verification QR
 
#### Scheme
##### [Private repo QR Codes wiki page](https://github.com/excalibur-enterprise/excalibur-server-v3.5/wiki/QR-codes)

---

### TODO:
 - mutual TLS service <--> service router
 - mutual TLS external component <--> router
--- 

## Diskusia
Vaše postrehy, nápady a otázky:
 - [Private API Router](#private-api-router) | potrebujeme to vôbec? 
 Ja by som to pridal ku [Client routru](#client-router), lebo je to v podstate to isté.
 - [Question] Ako zabezpečiť [klientov](#client-router)? 
 - [Question] [Inter-Service Communication](#inter-service-communication) | Každý servis môže volať každý iný servis?
