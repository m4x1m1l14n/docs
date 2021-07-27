# Používateľská príručka

## Excalibur

Excalibur slúži ako bezpečnostný token pre autentifikáciu bez hesiel. Používa váš mobilný telefón na overenie autentifikačných faktorov ako je poloha, PIN kód, odtlačok prsta, Face ID, atď.

Aby ste mohli používať Excalibur musíte si najprv nainštalovať mobilnú aplikáciu Excalibur. Aplikáciu nájdete na adrese [https://getexcalibur.com/get](https://getexcalibur.com) (v päte stránky). Po úspešnej inštalácií pokračujte na krok 2. [Registrácia](./#registracia)

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image001.png">
      <img alt="!Description" src="images/image001.png" />
    </a>
  </div>
</p>

### Prihlasovacia obrazovka Excalibur

Prihlasovacia obrazovka Excalibur je jednoduché užívateľské rozhranie, ktorého hlavným komponentom je dynamicky sa meniaci QR kód.

Z prihlasovacej obrazovky môžete:

1.  Prihlásiť sa do Vášho PC
2.  Registrovať sa do Excaliburu
3.  Skontrolovať pripojenie na Excalibur Server
4.  Pripojiť sa do sietí alebo adaptérov VPN
5.  Prepínať jazyk
6.  Prepínať nastavenia klávesnice
7.  Otvoriť Help sekciu 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image002.png">
      <img alt="!Description" src="images/image002.png" />
    </a>
  </div>
</p>

## Registrácia

Registrácia je proces, ktorým sa vytvára unikátne prepojenie medzi telefónom (identitou) a Excalibur serverom (spoločnosťou). Súčasťou registrácie je aj inicializácia bezpečnostných faktorov (ako napríklad PIN, biometrické faktory a poloha). 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" width="30%" />
    </a>
  </div>
</p>

!!! success "Vykonané"
    Registrácia je realizovaná ako samoregistrácia na počítači s nainštalovanou prihlasovacou obrazovkou Excalibur alebo formulára z Excalibur dasboard.

!!! info
    **Multicompany**

    Excalibur umožňuje registrovať  účet pre pre viac spoločností  / jeden účet pre jednu spoločnosť/ alebo prostredia v spoločnosti /Testovacie, produkčné atď./. Pre každý účet je použitý ten istý PIN kód. 

### Samoregistrácia z prihlasovacej obrazovky

Predpoklady:

1.  Lokálny / Doménový účet
2.  Heslo

Kroky:

1.  Kliknite “Registrovať” na prihlasovacej obrazovke vášho počítača (Ak máte na obrazovke len malý QR kód, kliknutím naň môžete maximalizovať prihlasovaciu obrazovku Excalibur)
2.  Vyplňte užívateľské meno, heslo a kliknite “Registrovať”
3.  Otvorte mobilnú aplikáciu Excalibur a naskenujte QR kód z obrazovky počítača
4.  Potvrďte registráciu na telefóne kliknutím na “Ok”
5.  Pokračujte na [Nastavenie faktorov](./#nastavenie-faktorov)

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image003.png">
      <img alt="!Description" src="images/image003.png" />
    </a>
  </div>
</p>

### Samoregistrácia z dashboardu

Predpoklady:

1.  Doménový účet
2.  Heslo

Kroky

1.  Napíšte do prehliadača <b>https://<span></span>vasadomena/register</b> pre prístup k registrácii.
2.  Vyplňte používateľské meno v tvare DOMÉNA\používateľské meno, heslo a kliknite “Submit".
3.  Otvorte mobilnú aplikáciu Excalibur a naskenujte QR kód z obrazovky počítača
4.  Potvrďte registráciu na telefóne kliknutím na “Ok”
5.  Pokračujte na [Nastavenie faktorov](./#nastavenie-faktorov)

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image06.png">
      <img alt="!Description" src="images/image06.png" />
    </a>
  </div>
</p>

### Nastavenie faktorov

Ako súčasť registrácie ste povinný nastaviť si svoje autentifikačné faktory. Budete požiadaný o povolenie zisťovania polohy zariadenia.

1.  Naskenujte váš odtlačok prsta alebo poskytnite Face ID (v prípade, že váš mobilný telefón tieto faktory poskytuje)
2.  Vytvorte si PIN kód ktorý budete používať na potvrdzovanie akcií prostredníctvom Excaliburu

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image47.png">
      <img alt="!Description" src="images/image47.png" width="30%" />
    </a>
      <a href="images/image32.png">
      <img alt="!Description" src="images/image32.png" width="30%" />
    </a>
      <a href="images/image62.png">
      <img alt="!Description" src="images/image62.png" width="30%" />
    </a>
  </div>
</p>


## Prihlásenie

Excalibur slúži ako bezpečnostný token pre autentifikáciu bez hesiel. 
Pre prihlásenie postupujte nasledovne:

1.  Naskenujte prihlasovacie QR mobilnou aplikáciou Excalibur
2.  Potvrdte zadaním požadovaných autentifikačných faktorov (PIN, odtlačok prsta alebo Face ID)
3.  Počítač by vás mal automaticky prihlásiť

Excalibur vám umožňuje robiť niekoľko rôznych typov prihlásení: 

  1.  Online prihlásenie 
  2.  OTP prihlásenie
  3.  Prihlásenie bez telefónu

**Ak máte na obrazovke len malý QR kód, kliknutím naň môžete maximalizovať prihlasovaciu obrazovku Excalibur**

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image004.png">
      <img alt="!Description" src="images/image004.png" />
    </a>
  </div>
</p>


### Online prihlásenie

V prípade, že je váš počítač aj telefón online,  Excalibur vykoná online prihlásenie, kde po zadaní autentifikačných faktorov budete prihlásený automaticky

1.  Naskenujte prihlasovacie QR z obrazovky počítača mobilnou aplikáciou Excalibur
2.  Potvrdte zadaním požadovaných autentifikačných faktorov (PIN, odtlačok prsta, Face ID)
3.  Počítač by vás mal automaticky prihlásiť, 
ak nie:
    1. Pokračujte na [Statické heslo](./#staticke-heslo) ak vás Excalibur požiada o aktuálne heslo.
    2. Pokračujte na [Expirované heslo](./#expirovane-heslo) ak je vaše heslo exspirované a Excalibur vás požiada o zadanie nového hesla
    3. Pokračujte na [OTP prihlásenie](./#otp-prihlasenie) ak Excalibur vygeneruje OTP kód. Pokiaľ sú PC a Token v rovnakej sieti, tak sa token pokúša odoslať dáta cez SSDP protocol

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image001.png">
      <img alt="!Description" src="images/image001.png" />
    </a>
  </div>
</p>

#### Statické heslo

Počas prihlásenia vás môže Excalibur požiadať o vaše aktuálne heslo. 
V tom prípade:

1.  Vyplňte vaše aktuálne heslo
2.  Kliknite na tlačidlo “Login”
3.  Počítač by vás mal automaticky prihlásiť

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image005.png">
      <img alt="!Description" src="images/image005.png" />
    </a>
  </div>
</p>

#### Expirované heslo

V prípade, že je vaše heslo z dôvodu bezpečnostnej politiky vašej spoločnosti expirované, Excalibur vás môže požiadať o vytvorenie nového hesla. Vtedy:

1.  Vyplňte vaše aktuálne heslo
2.  Vyplňte vaše nové heslo
3.  Potvrďte kliknutím na tlačidlo “Change”
4.  Počítač by vás mal automaticky prihlásiť

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image006.png">
      <img alt="!Description" src="images/image006.png" />
    </a>
  </div>
</p>

### OTP prihlásenie

V prípade, že je váš počítač alebo telefón offline, aplikácia Excalibur môže vygenerovať krátky OTP kód s obmedzenou platnosťou namiesto toho, aby vás automaticky prihlásila. Vtedy:

1.  Opíšte OTP kód do OTP políčka obrazovky uzamknutia vášho počítača
2.  Potvrdte stlačením klávesy “ENTER” na klávesnici alebo kliknutím na potvrdzovacie tlačidlo

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image007.png">
      <img alt="!Description" src="images/image007.png" />
    </a>
  </div>
</p>

!!! info
    Niekedy sa môže stať, že token zobrazí rovnaké relácie s online alebo uzamknutím indikátorom. Môže to znamenať, že relácie neboli správne spracované. Excalibur automaticky uzavrie relácie s vypršanou platnosťou po piatich dňoch.

### Prihlásenie bez telefónu

V prípade, že si zabudnete váš telefón, stále sa môžete prihlásiť do počítača použitím Excaliburu

1.  Kliknite na tlačítko “Forgotten phone” na prihlasovacej obrazovky vášho počítača
2.  Vyplňte vaše používateľské meno, Excalibur PIN kód a dôvod prečo nemôžete použiť mobilnú aplikáciu Excalibur na prihlásenie
3.  Potvrďte kliknutím na tlačidlo “Login”
4.  Počkajte na Administrátora, Service Desk operátora, peerov alebo vášho nadriadeného, aby vám prihlásenie potvrdil
5.  Na základe pravidiel používateľa, majú overovatelia možnosť vybrať na svojom tokene dobu, počas ktorej sa používateľ prihlási bez ďalšieho overovania. Používateľ už len zadá používateľské meno, PIN a dôvod

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image008.png">
      <img alt="!Description" src="images/image008.png" />
    </a>
  </div>
</p>

## Potvrdenie akcie

V prípade, že pristupujete na služby ako VPN, SIP telefón alebo webové stránky, Excalibur vás môže požiadať o dodatočné potvrdenie pomocou notifikácie:

1.  Overte akciu ktorá sa vykonáva
2.  Potvrďte alebo zrušte akciu
3.  Zadajte požadované autentifikačné faktory (PIN, odtlačok prsta alebo Face ID)

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image054.png">
      <img alt="!Description" src="images/image054.png" width="30%" />
    </a>
      <a href="images/image029.png">
      <img alt="!Description" src="images/image029.png" width="30%" />
    </a>
      <a href="images/image063.png">
      <img alt="!Description" src="images/image063.png" width="30%" />
    </a>
  </div>
</p>

## Mobilná aplikácia 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image009.png">
      <img alt="!Description" src="images/image009.png" width="30%" />
    </a>
  </div>
</p>

Mobilná aplikácia Excalibur umožňuje prihlásenie do počítačov a potvrdzovanie akcií bez hesiel len použitím autentifikačných faktorov

Vstupným bodom aplikácie je mapa s aktuálnou polohou telefónu a zoznamom aktívnych relácií. V prípade že neexistuje žiadna relácia automaticky sa spúšťa QR skener.

### Hlavná ponuka aplikácie:

![](images/image16.png) História - podrobný zoznam všetkých autentifikovaných relácií

![](images/image24.png) Skener - skener pre zosnímanie podporovaných QR kódov (login, register, …)

![](images/image3.png) Nastavenia - zoznam s predvoľbami registrovaných spoločnosti (identít) 

### Ukončenie relácie (uzamknutie/odhlásenie)

Excalibur vám vždy zobrazí všetky vaše aktívne relácie a dovolí vám ich uzamknúť/odhlásiť aj keď nie ste pri počítači

Pre uzamknutie/odhlásenie jednoducho:

1.  Vyberte reláciu zo zoznamu relácii
2.  Kliknite na tlačidlo <img align="center" src="images/image6.png" width="15px">
3.  Zvoľte “Lock” alebo “Logout”

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image25.png">
      <img alt="!Description" src="images/image25.png" width="30%" />
    </a>
      <a href="images/image40.png">
      <img alt="!Description" src="images/image40.png" width="30%" />
    </a>
      <a href="images/image28.png">
      <img alt="!Description" src="images/image28.png" width="30%" />
    </a>
  </div>
</p>

Pre odomknutie/odhlásenie jednoducho:

1.  Vyberte reláciu zo zoznamu relácii
2.  Kliknite na tlačidlo <img align="center" src="images/image6.png" width="15px"> button
3.  Zvoľte “Unlock” alebo “Logout”

!!! info
    Možnosť odomknutia je možná iba z miesta redchádzajúceho prihlásenia. V prípade, že Užívateľ zmenil polohu, musí pre prihlásenie znovu naskenovať QR kód.

!!! info
    Offline odomknutie z relácie nie je možné. Ak je token offline a používateľ sa pokúša odomknúť PC, aplikácia vyžiada oskenovanie QR kódu.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image114.png">
      <img alt="!Description" src="images/image114.png" width="30%" />
    </a>
  </div>
</p>

!!! info
    PAM relácia nemá možnosť Odomknutia/Uzamknutia. Relácia nemá <img align="center" src="images/image6.png" width="15px"> tlačidlo. Pre ukončenie PAM relácie, zatvorte PAM tab v prehliadači.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image115.png">
      <img alt="!Description" src="images/image115.png" width="30%" />
    </a>
  </div>
</p

<p>
</p>

### História relácií

Excalibur vám umožňuje zobraziť si históriu vašich relácií

1.  Kliknite na tlačidlo Histórie relácií na ľavej strane spodného panelu aplikácie <img align="center" src="images/image16.png" width="24px%">
2.  Skrolujte vašu históriou prípadne si zmeňte zvolený mesiac.
3.  Po zvolení špecifickej relácie zo zoznamu sa zobrazí detail a poloha relácie.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image07.png">
      <img alt="!Description" src="images/image07.png" width="30%" />
    </a>
  </div>
</p>

### Zmena PIN kódu

V prípade, že si chcete zmeniť PIN kód jednoducho:

1.  Kliknite na nastavenia aplikácie :octicons-gear-16:
2.  Kliknite na “Reset PIN”
3.  Potvrdte zadaním požadovaných autentifikačných faktorov (PIN, odtlačok prsta, Face ID)
4.  Zadajte váš nový PIN kód

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image30.png">
      <img alt="!Description" src="images/image30.png" width="30%" />
    </a>
      <a href="images/image38.png">
      <img alt="!Description" src="images/image38.png" width="30%" />
    </a>
      <a href="images/image21.png">
      <img alt="!Description" src="images/image21.png" width="30%" />
    </a>
      <a href="images/image59.png">
      <img alt="!Description" src="images/image59.png" width="30%" />
    </a>
  </div>
</p>

!!! attention "Upozornenie"
    V prípade viacerých účtov je potrebný reset PIN pre všetky účty. Po prvom resetovaní PIN kódu vás token požiada o obnovenie PIN kódu pre ďalší účet. Zadajte rovnaký PIN. Ak je zrušený reset PIN pre ďalší účet, token vás informuje o nerovnakom PIN kóde. 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image87.png">
      <img alt="!Description" src="images/image87.png" width="30%" />
    </a>
      <a href="images/image88.png">
      <img alt="!Description" src="images/image88.png" width="30%" />
    </a>
      <a href="images/image89.png">
      <img alt="!Description" src="images/image89.png" width="30%" />
    </a>
  </div>
</p>

### Zobrazenie hesla

Aplikácia Excalibur umožňuje zobraziť vaše heslo na vašom registrovanom telefóne. Táto možnosť môže byť povolená alebo zakázaná bezpečnostnými pravidlami spoločnosti. 

1.  Kliknite na nastavenia aplikácie :octicons-gear-16:
2.  Kliknite na vašu spoločnosť
3.  Kliknite na Váš účet
4.  Kliknite na “Show password”
5.  Poskytnite faktory a potvrďte pre zobrazenie hesla

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image30.png">
      <img alt="!Description" src="images/image30.png" width="30%" />
    </a>
      <a href="images/image22.png">
      <img alt="!Description" src="images/image22.png" width="30%" />
    </a>
      <a href="images/image14.png">
      <img alt="!Description" src="images/image14.png" width="30%" />
    </a>
      <a href="images/image20.png">
      <img alt="!Description" src="images/image20.png" width="30%" />
    </a>
      <a href="images/image36.png">
      <img alt="!Description" src="images/image36.png" width="30%" />
    </a>
  </div>
</p>


### Domáce lokácie

Ak chcete povoliť prácu z domova, je možné nastaviť domáce lokality na prihlásenie do PC klienta alebo Dashboardu.

!!! info
    Bezpečnostná politika predvolene neumožňuje nastavenie polohy.

Pridanie lokalít

1.  Kliknite na nastavenia aplikácie :octicons-gear-16:        
2.  Vyberte  “Home geofences”.
3.  Nájdite vašu adresu použitím “Search address” poľa a na mape nájdite vašu domácu lokalitu. 
4.  Ťuknite na zvolené miesto a potvrďte s “Add geofence” vaše domáce geozóny.
5.  Poskytnite požadované faktory.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image58.png">
      <img alt="!Description" src="images/image58.png" width="30%" />
    </a>
      <a href="images/image52.png">
      <img alt="!Description" src="images/image52.png" width="30%" />
    </a>
      <a href="images/image53.png">
      <img alt="!Description" src="images/image53.png" width="30%" />
    </a>
  </div>
</p>

**Zmazanie lokalít**

1.  Choďte “Home geofences”.
2.  Zvolte lokalitu ktorú chcete zmazať a kliknite na ňu.
3.  Pre potvrdenie kliknite na “Remove geofence”

!!! attention "Upozornenie"
    Ak bezpečnostná politika spoločnosti obmedzuje počet definovaných domácich lokalít a používateľ sa pokúsi definovať viac, ako je povolené, zobrazí sa varovanie.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image11.png">
      <img alt="!Description" src="images/image11.png" width="30%" />
    </a>
      <a href="images/image39.png">
      <img alt="!Description" src="images/image39.png" width="30%" />
    </a>
      <a href="images/image23.png">
      <img alt="!Description" src="images/image23.png" width="30%" />
    </a>
  </div>
</p>

!!! info
    Poskytovanie polohy / GPS / musí byť povolené, aby sa nastavila domáca poloha. Ak je vypnutá, aplikácia vás požiada o jej povolenie. Ak odmietnete povolenie, zobrazí sa výstražný dialóg.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image82.png">
      <img alt="!Description" src="images/image82.png" width="30%" />
    </a>
      <a href="images/image83.png">
      <img alt="!Description" src="images/image83.png" width="30%" />
    </a>
      <a href="images/image84.png">
      <img alt="!Description" src="images/image84.png" width="30%" />
    </a>
  </div>
</p>

### Nahlásenie problému

Ak máte akýkoľvek problém s aplikáciou Excalibur, máte možnosť nahlásiť správu s problémom.

1.  Kliknite na nastavenia aplikácie :octicons-gear-16: 
2.  Posuňte obrazovku smerom nahor 
3.  Kliknite na “Report a problem”
4.  Ak chcete byť kontaktovaný vývojárom, vyplňte email.
5.  Popíšte váš problém a odošlite správu s tlačidlom “Send” umiestneným vpravo hore.
6.  Pre odoslanie reportu musí byť povolené "Používanie & diagnostika".  Ak nie, aplikácia vás požiada o povolenie ich zapnúť. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image19.png">
      <img alt="!Description" src="images/image19.png" width="30%" />
    </a>
      <a href="images/image50.png">
      <img alt="!Description" src="images/image50.png" width="30%" />
    </a>
      <a href="images/image050.png">
      <img alt="!Description" src="images/image050.png" width="30%" />
    </a>
  </div>
</p>

### Používanie & Diagnostika

Ak sa vyskytla chyba, aplikácia umožňuje poslať logy tokenu predajcovi.

1.  Kliknite na nastavenia aplikácie :octicons-gear-16:
2.  Kliknite na "Usage & Diagnostics" povoľte ich

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image051.png">
      <img alt="!Description" src="images/image051.png" width="30%" />
    </a>
      <a href="images/image052.png">
      <img alt="!Description" src="images/image052.png" width="30%" />
    </a>
      <a href="images/image30.png">
      <img alt="!Description" src="images/image30.png" width="30%" />
    </a>
  </div>
</p>

### Téma aplikácie

Od verzie 3.4.8 poskytuje aplikácia Excalibur možnosť nastaviť tému Tokenu. Token má predvolene prednastavenú tému podľa režimu zariadenia (svetlý / tmavý). Ak chcete nastaviť inú tému, vyberte Light / Dark tému.

1.  Kliknite na nastavenia aplikácie :octicons-gear-16:
2.  Kliknite na "App Theme".
3.  Zvoľte požadovanú tému.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image99.png">
      <img alt="!Description" src="images/image99.png" width="30%" />
    </a>
      <a href="images/image97.png">
      <img alt="!Description" src="images/image97.png" width="30%" />
    </a>
      <a href="images/image98.png">
      <img alt="!Description" src="images/image98.png" width="30%" />
    </a>
  </div>
</p>


### Beh na pozadí & Vibrácie

Excalibur aplikácia poskytuje možnosť vypnúť / zapnúť Beh na pozadí a Vibrácie. Predvolene sú tieto nastavenia zapnuté.. 

**Beh na pozadí**

1.  Kliknite na nastavenia aplikácie :octicons-gear-16:
2.  Kliknite na tlačidlo “Background running”.
3.  Povoľte alebo kliknite na "Disable" 

!!! info
    Od verzie 3.4.8 sú tieto nastavenia predvolene vypnuté.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image30.png">
      <img alt="!Description" src="images/image30.png" width="30%" />
    </a>
      <a href="images/image13.png">
      <img alt="!Description" src="images/image13.png" width="30%" />
    </a>
      <a href="images/image68.png">
      <img alt="!Description" src="images/image68.png" width="30%" />
    </a>
  </div>
</p>

**Vibrácie**

1.  Kliknite na nastavenia aplikácie :octicons-gear-16:
2.  Kliknite na tlačidlo “Vibrácie”

!!! info
    Beh na pozadí poskytuje lepšiu rýchlosť aplikácie pri spustení. Aplikácia nezbiera žiadne dáta na pozadí.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image30.png">
      <img alt="!Description" src="images/image30.png" width="30%" />
    </a>
      <a href="images/image46.png">
      <img alt="!Description" src="images/image46.png" width="30%" />
    </a>
      </div>
</p>

### Ukončenie aplikácie

Pre zatvorenie aplikácie nasledujte kroky:

1.  Kliknite na nastavenia aplikácie :octicons-gear-16: a posuňte nadol.
2.  Click on “Exit App” button
3.  Confirm Exit

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image27.png">
      <img alt="!Description" src="images/image27.png" width="30%" />
    </a>
      <a href="images/image10.png">
      <img alt="!Description" src="images/image10.png" width="30%" />
    </a>
      <a href="images/image31.png">
      <img alt="!Description" src="images/image31.png" width="30%" />
    </a>
  </div>
</p>

### Detekcia podsunutej polohy

Keď Excalibur zistí falošnú polohu, aplikácia zobrazí informačný dialóg na hlavnej obrazovke ako aj na každej obrazovke akcie po kontrole faktorov.
Nasledujúce funkcie sú obmedzené:

1.  Používatelia nevidia na mape svoju vlastnú polohu.
2.  Nastavenie domácej polohy je blokované. 

!!! warning "Výstraha"
    Pokiaľ vidíte tento informačný dialóg, skontrolujte si prosím zariadenie.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image112.png">
      <img alt="!Description" src="images/image112.png" width="30%" />
    </a>
      <a href="images/image111.png">
      <img alt="!Description" src="images/image111.png" width="30%" />
      </a>
  </div>
</p>

### Detekcia rootnutých zariadení

Keď je zariadenie rootnuté alebo je jeho integrita zmenená, aplikácia zobrazí informačný dialóg. Aplikácia v tomto prípade obmedzí mapové služby, ako sú nastavenie domácej lokácie z telefónu, a používateľ taktiež nevidí svoju aktuálnu polohu na mape. Ostatné funkcie sú povolené.

!!! warning "Výstraha"
    Pokiaľ vidíte tento informačný dialóg, skontrolujte si prosím zariadenie. Vaše dáta môžu byť poškodené!!

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image113.png">
      <img alt="!Description" src="images/image113.png" width="30%" />
    </a>
    </div>
</p>

### O aplikácii

Od verzie 3.4.2 aplikácia zobrazuje informácie o aplikácii a knižniciach tretích strán, ktoré sa používajú.

1.  Kliknite na nastavenia aplikácie :octicons-gear-16: a posunte sa nadol.
2.  Kliknite na tlačidlo “About App”

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image72.png">
      <img alt="!Description" src="images/image72.png" width="30%" />
    </a>
      <a href="images/image71.png">
      <img alt="!Description" src="images/image71.png" width="30%" />
    </a>
    </div>
</p>

## Verifikácia kolegov

V prípade, že je potrebné overiť vášho kolegu aplikáciou Excalibur, aby si mohol napríklad zmeniť PIN, prípadne sa prihlásiť do počítača:

1.  Naskenujte kolegom vygenerovaný QR kód
2.  Overte jeho identitu a akciu ktorú vykonáva a kliknite  “Verify”
3.  Potvrdte zadaním požadovaných autentifikačných faktorov
(PIN, odtlačok prsta, Face ID)


<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image010.png">
      <img alt="!Description" src="images/image010.png" width="30%" />
    </a>
      <a href="images/image011.png">
      <img alt="!Description" src="images/image011.png" width="30%" />
    </a>
      <a href="images/image012.png">
      <img alt="!Description" src="images/image012.png" width="30%" />
    </a>
  </div>
</p>

!!! info
    ### Peer verifikácia
    Peer verifikácia je overenie kolegom. Jedná sa o špeciálny typ akcie, kedy dvaja kolegovia potvrdia akciu iného kolegu. Peer verifikácia može byť použitá pre každý typ Excalibur akcie.

Pre viac informácii o Peer verifikácii si pozrite nasledujúcu dokumentáciu:

[Používateľská príručka pre Dashboard](../../getting-started/excalibur-user-dashboard-manual-sk/#prihlasenie-bez-tokenu)

[Manažment bezpečnostných politík EN](../../setup/excalibur-security-policies-management/#tokenless-authentication)

[Popis rolí EN](../../setup/excalibur-enterprise-roles-description/#peer)

<a class="lightGallery" data-iframe="true" href="https://www.youtube.com/embed/ZD5TvGnai5s" >Peer verifikácia v prípade prihlásenia bez telefónu EN</a>

## Pomoc

### Tutoriál

Po úspešnej prvej registrácii sa zobrazí tutoriál. Tutoriál poskytuje rýchlu príručku, kde nájdete skener; ako uzamknúť / odomknúť reláciu; ako skontrolovať históriu relácii; nastavenia. Tutoriál je ukončený po vykonaní všetkých krokov alebo ak kliknutím na tlačidlo X. Ak používateľ zavrie tutoriál skôr ako skončí, po úspešnej akcii sa tento tutoriál znova zobrazí a pokračuje ďalej.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image92.png">
      <img alt="!Description" src="images/image92.png" width="30%" />
    </a>
      <a href="images/image93.png">
      <img alt="!Description" src="images/image93.png" width="30%" />
    </a>
      <a href="images/image94.png">
      <img alt="!Description" src="images/image94.png" width="30%" />
    </a>
      <a href="images/image95.png">
      <img alt="!Description" src="images/image95.png" width="30%" />
    </a>
  </div>
</p>

### Ako povoliť fotoaparát

Po prvom spustení žiada aplikácia povolenie na prístupu k fotoaparátu. Je potrebné umožniť to kvôli možnosti skenovania registračného alebo prihlasovacieho QR kódu. V prípade, že toto povolenie zrušíte a chcete povoliť fotoaparát, zatvorte aplikáciu a znova ju spustite. Aplikácia vás požiada o povolenie používať fotoaparát. prípadne je možné povoliť fotoaparát v nastaveniach zariadenia. 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image100.png">
      <img alt="!Description" src="images/image100.png" width="30%" />
    </a>
      <a href="images/image101.png">
      <img alt="!Description" src="images/image101.png" width="30%" />
    </a>
      <a href="images/image102.png">
      <img alt="!Description" src="images/image102.png" width="30%" />
    </a>
  </div>
</p>

### Ako povoliť poskytovanie polohy

Poskytnutie polohy slúži na lepšie prácu s Excalibur / token zobrazuje vašu polohu na mape, politika môže vyžadovať konkrétne miesto pre akciu /. Aplikácia vás požiada o povolenie poskytovania polohy počas procesu registrácie / alebo inej akcie /. Ak bezpečnostná politika vyžaduje povolenie poskytovania polohy, povoľte ju. Pokiaľ je poskytovanie polohy zakázané a vy ju chcete povoliť, kliknite na tlačidlo **Location services are required** a povoľte žiadosť. Prípadne je možné že v nastaveniach zariadenia povoliť určovanie polohy.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image103.png">
      <img alt="!Description" src="images/image103.png" width="30%" />
    </a>
      <a href="images/image104.png">
      <img alt="!Description" src="images/image104.png" width="30%" />
    </a>
  </div>
</p>

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image106.png">
      <img alt="!Description" src="images/image106.png" width="30%" />
    </a>
      <a href="images/image105.png">
      <img alt="!Description" src="images/image105.png" width="30%" />
    </a>
  </div>
</p>

### Tlačidlo Learn more

Toto tlačidlo sa zobrazuje na obrazovke skenera alebo na obrazovke, keď je akcia vypršaná alebo blokovaná. Kliknutím na tlačidlo **Learn more** nájdete vysvetlenie prihlásenia alebo informácie o tom, prečo akcia nebola úspešná a ako vyriešiť problém. Ak problém stále pretrváva, kontaktujte svojho správcu.

**Skener**:
<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image77.png">
      <img alt="!Description" src="images/image77.png" width="30%" />
    </a>
      <a href="images/image78.png">
      <img alt="!Description" src="images/image78.png" width="30%" />
    </a>
  </div>
</p>

**Vypršaná akcia**:
<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image73.png">
      <img alt="!Description" src="images/image73.png" width="30%" />
    </a>
      <a href="images/image74.png">
      <img alt="!Description" src="images/image74.png" width="30%" />
    </a>
  </div>
</p>

**Blokovaná akcia**:
<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image75.png">
      <img alt="!Description" src="images/image75.png" width="30%" />
    </a>
      <a href="images/image76.png">
      <img alt="!Description" src="images/image76.png" width="30%" />
    </a>
  </div>
</p>

### Neúspešné offline prihlásenie

Pre OTP prihlásenie do počítača je potrebné vykonať prvé online prihlásenie. Počas tohto postupu sa vygeneruje tabuľka s OTP kódmi. Ak bolo prvé online prihlásenie úspešné a problém stále pretrváva, môže to znamenať problém so sieťovým pripojením. Ak nie, kontaktujte svojho správcu.

!!! attention "Upozornenie"
    **Offline login do Excalibur Dashboard nie je možný**. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image79.png">
      <img alt="!Description" src="images/image79.png" width="30%" />
    </a>
    </div>
</p>

### Poškodená registrácia

Spoločnosť môže mať viac prostredí Excalibur / DEVEL, INT, VÝROBA atď. /. Pre každé prostredie je potrebné použiť jedinečný certifikát. V prípade, že spoločnosť používa rovnaký certifikát pre všetky prostredia, tak po skenovaní registračného QR sa na tokene zobrazí upozornenie na poškodenú registráciu. Ak token zobrazuje toto upozornenie, pokračujte v registrácii znova. Údaje z vášho tokenu boli odstránené. Ak problém s registráciou pretrváva, kontaktujte svojho správcu

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image96.png">
      <img alt="!Description" src="images/image96.png" width="30%" />
    </a>
    </div>
</p>

### Aktualizácia tokenu 

Ak je vydaná nová verzia Excalibur tokenu a spustíte token, budete informovaní o novej aktualizácii. Ak chcete aktualizovať aplikáciu, kliknite na tlačidlo Aktualizovať. Potom budete presmerovaní do obchodu, kde je možné aktualizovať token.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image81.png">
      <img alt="!Description" src="images/image81.png" width="30%" />
    </a>
    </div>
</p>

### Detegovaný problém

Tento dialóg sa zobrazuje, keď sú vaše pokusy o akciu neúspešné. Môže to znamenať problém so sieťovým pripojením. Kliknutím na tlačidlo **Exit** bude aplikácia ukončená. Potom spustite aplikáciu a skúste to znova.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image80.png">
      <img alt="!Description" src="images/image80.png" width="30%" />
    </a>
    </div>
</p>

### Biometria bola zmenená

When biometry on iOS device has been changed, Excalibur token detects it and asks a user to Reset PIN. Then biometry will be initialized. If initialization of biometry failed, it can indicate problem with security enclave on the device.

Keď bola biometria na iOS zariadení zmenená, Excalibur token to zistí a požiada používateľa o obnovenie PIN kódu. Následne sa inicializuje biometria. Ak zlyhala inicializácia biometrie, môže to znamenať problém s bezpečnostnou enklávou v zariadení.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image85.png">
      <img alt="!Description" src="images/image85.png" width="30%" />
    </a>
      <a href="images/image86.png">
      <img alt="!Description" src="images/image86.png" width="30%" />
    </a>
    </div>
</p>

### Zmazanie účtu

Excalibur umožňuje vymazať účet z tokenu používateľa. Používateľ môže vymazať účet na dvoch miestach.

1.  V Nastaveniach - dlhým dotykom prsta na účte sa zobrazí dialóg na odstránenie účtu.
2.  V Detaile používateľa - dlhým dotykom prsta na účte sa zobrazí dialóg na odstránenie účtu.

V obidvoch prípadoch potvrďte akciu a účet bude odstránený.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image90.png">
      <img alt="!Description" src="images/image90.png" width="30%" />
    </a>
      <a href="images/image91.png">
      <img alt="!Description" src="images/image91.png" width="30%" />
    </a>
    </div>
</p>

### Nezobrazené heslo

Po resetovaní hesla token nie je schopný zobraziť heslo, kým nebude vložené nové heslo do klienta Excalibur, ako je opísané v kapitole [Statické heslo](./#staticke-heslo). Ak nepoznáte nové heslo, požiadajte správcu o nové heslo.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image107.png">
      <img alt="!Description" src="images/image107.png" width="30%" />
    </a>
    </div>
</p>

### Neúspešné prihlásenie - Expirované QR

Pokiaľ vidíte túto chybovú správu:

1.  Ak sa pokúšate prihlásiť do Dashboardu, refrešnite váš prehliadač. 
2.  Ak sa pokúšate prihlásiť do Clienta, skúste minimalizovať / maximalizovať obrazovku clienta alebo reštartovať váš počítač.

!!! attention "Upozornenie"
      Ak problém pretrváva, kontaktujte vášho administrátora.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image116.png">
      <img alt="!Description" src="images/image116.png" width="30%" />
    </a>
    </div>
</p>

### Bezpečnostní aktualizácia

Ak update aplikácie obsahuje bezpečnostný update, potom vás Excalibur Token požiada o resetovanie faktorov (PIN a Biometria). 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image117.png">
      <img alt="!Description" src="images/image117.png" width="30%" />
    </a>
    </div>
</p>

!!! Attention "Upozornenie"
    **Dialóog sa zobrazí na zariadeniach kde má Excalibur Token inicializovanú biometriu ako faktor.**

## Ďalšia dokumentácia

[Excalibur User Dashboard Manual SK](../../getting-started/excalibur-user-dashboard-manual-sk/README.md)

[EXC USER README EN](../../additional-documentation/exc-user-readme-en/README.md)

[Excalibur FAQ](../../faq/excalibur-faq/README.md)

<script>
    function readyPage() {
        document.addEventListener('DOMContentLoaded', function() {
            var elements = document.querySelectorAll(".lightGallery");
            for (var i = 0; i < elements.length; i++) {
                lightGallery(elements[i], {
                    selector: 'this',
                    iframeMaxWidth: '1280px'
                });
            }
        }, false);
    }
    readyPage();
</script>