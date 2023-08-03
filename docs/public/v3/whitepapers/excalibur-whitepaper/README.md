# Excalibur Whitepaper

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Table of Contents

- [Excalibur Whitepaper](#excalibur-whitepaper)
  - [Table of Contents](#table-of-contents)
  - [Glossary](#glossary)
  - [Introduction](#introduction)
  - [Excalibur Design](#excalibur-design)
  - [Excalibur Components](#excalibur-components)
  - [Excalibur Topology for On-premise deployment](#excalibur-topology-for-on-premise-deployment)
  - [Deployment considerations](#deployment-considerations)
    - [Ports](#ports)
  - [Certificates](#certificates)
    - [Server certificate](#server-certificate)
    - [Facade certificate](#facade-certificate)
    - [Token certificates](#token-certificates)
      - [Built-in certificate](#built-in-certificate)
      - [Issued certificate](#issued-certificate)
    - [Client certificates](#client-certificates)
      - [Built-in certificate](#built-in-certificate-1)
      - [Issued certificate](#issued-certificate-1)
    - [User certificate](#user-certificate)
  - [Cryptographic operations](#cryptographicoperations)
    - [Signing entries](#signing-entries)
    - [Signature verification](#signature-verification)
    - [Cryptographic parameters](#cryptographic-parameters)
    - [Token TLS certificate initialization](#token-tls-certificate-initialization)
    - [Client TLS certificate initialization](#client-tls-certificate-initialization)
  - [Policies and Factors](#policies-and-factors)
    - [Factor Verification](#factor-verification)
  - [Excalibur Actions](#excalibur-actions)
    - [Registration](#registration)
      - [Registration QR code](#registration-qr-code)
      - [User registration](#user-registration)
    - [Authentication](#authentication)
    - [Authentication (Dashboard / WebSDK)](#authentication-dashboard--websdk)
      - [Dashboard authentication QR code generation](#dashboard-authentication-qr-code-generation)
        - [Authentication not-fulfilled](#authentication-not-fulfilled)
        - [Authentication fulfilled](#authentication-fulfilled)
      - [Authenticating user to Dashboard / WebSDK](#authenticating-user-to-dashboard--websdk)
    - [Authentication (PC client)](#authentication-pc-client)
      - [PC client authentication QR code generation](#pc-client-authentication-qr-code-generation)
      - [Authenticating user to PC client](#authenticating-user-to-pc-client)
      - [Authenticating user to PC client (offline)](#authenticating-user-to-pc-client-offline)
      - [Dynamic Passwords](#dynamic-passwords)
    - [Authorization](#authorization)
    - [Verification](#verification)
    - [Factor reset](#factor-reset)
  - [Further materials](#further-materials)

## Glossary

| Term | Definition |
|---|---|
| Manager | Manager is the user's direct superior. |
| Peer | Peers are co-workers who share the same manager as the user. |
| Company | Company is an organization / entity / unit of organizational structure common for a group of users. |
| User | User is the end-user which is using Excalibur to Authenticate, Authorize, Verify etc. |
| Account | Account is a set of credentials (username, password) used to authenticate the User. |
| Token | Token is the smartphone with Excalibur mobile application installed. |
| Client | Client is any end-point where the User logs into utilizing the Token. |
| Facade | Facade is Active Directory (AD) integration component. |
| Server | Server provides a persistent network & storage central point. |
| CA | Cloud-based Excalibur Certificate Authority. |
| Intermediate CA | Each Excalibur Server acts as an Intermediate CA for issuing certificates to its Clients and Tokens. |
| Dashboard | Dashboard is a web-based management interface for Excalibur. |
| Factor | Factor is a method of authentication, such as fingerprint, PIN, face recognition etc. |
| Policy | Policy is a set of rules specified for an action performed by Excalibur User which needs to be fulfilled to allow the action. |
| Intent | Intent is a DB entry which represents an action performed by Excalibur User. |
| OTP | One-time password. |
| mTLS | Mutually authenticated TLS. |
| CSR | Certificate Signing Request. |
| AD | Active Directory. |
| ADDC | Active Directory Domain Controller. |
| gMSA | Group Managed Service Account. |
| SAML | Security Assertion Markup Language. |
| ADFS | Active Directory Federation Services. |
| LDAP | Lightweight Directory Access Protocol. |
| Crypto-parts | Crypto-parts are parts of account password which are stored separately on different components and are used to generate the password when needed which is product of XOR operation of the two. |


## Introduction

**Excalibur utilizes** the user’s **smartphone** to act **as a secure hardware token for** any and all **authentication and authorization** needs.

The ultimate goal is to move all forms of **authentication** and **authorization** away from **passwords**, replace them seamlessly with **smartphone-based strong but user friendly multi-factor authentication**. **Excalibur's** unique value is in providing **backward compatibility** with all the applications, **Operating Systems (OS)** and services used today thus creating a bridge between the **password-based present** and **password-less future**.

One of the core innovations of Excalibur is its ability to defeat all attacks on credentials as Excalibur is able to automatically change a password on each login. In the Excalibur user flow – the password is no longer entered by the user – the user never even knows the password, it is just a random string used in the background, seamlessly injected into the login process by Excalibur. The user instead just interacts with the smartphone – using it to provide various authentication factors as required by the defined security policy. In case user needs to know his current password for any reason, he can use the 'Show Password' feature in the Excalibur application. This feature will display their current password after providing the required authentication factors.

Clearly for such a scheme to work - compatibility is the decisive factor. Excalibur supports all major platforms and authentication protocols – yet there always might be some legacy apps that require custom integration. To deal with such situations and allow for a gradual rollout - Excalibur supports on-demand displaying of a randomly generated password after successful authentication. This means even if there are systems not supported by Excalibur, the user will just need to retype a OTP password which will be changed after use.

There are several ways how Excalibur is able to handle on-boarding, either via sending a registration QR via email or if password based authentication is still used self-registration can be performed.</p>

During self-registration, the user is asked to provide the current password. This password is used for a purpose of authenticating the user – at the moment when initialization is performed – the user is still using password based authentication. Passwords are verified – and changed automatically.

## Excalibur Design

Excalibur was designed to overcome limitations of existing authentication systems, core design elements can be summarized as:

-   **Straightforward user experience** with no room for error or the possibility for the user to delegate access – eliminating human element weaknesses and exploitation attacks such as social-engineering or phishing.

-   **Elimination of passwords** as means of User authentication – thus no more passwords to remember.

-   **Replacing static passwords with a distributed PKI scheme** – passwords are still utilized on background to provide legacy compatibility with all the password-based systems used today but can be dynamically changed on each use thus degrading their security value to one-time passwords, thus no more passwords to steal / reuse.

-   **Physical security and peer-verification** – by “freeing” authentication from passwords, unique novel authentication / authorization flows are possible – colleagues / managers are able to verify directly from their mobile phone that you are really you instead of having to wait for IT Security to react in case of any security incident / policy violation thus allowing for stricter policies, yet dynamically adjusting to real life needs.

-   **Avoiding a single point of failure** – the system must be fail-safe from both reliability and security perspectives even in worst case situations.
-   **Reliability perspective** – Users must always be able to login in any online or offline situation even if any / all Excalibur components fail.
-   **Security perspective** – even if any single Excalibur component is fully compromised, the system function must not be affected, this is accomplished by distributed storage of credentials (an XOR random scheme, protecting data at rest) and a distributed PKI scheme providing means to verify authenticity of each action and event in a distributed manner, where every action has to be signed and verified by multiple separate components - meaning that even if Excalibur Server would be totally compromised attacker would not be able to gain access to any Client or impersonate any Token. (security assumptions apply - Facade is isolated, connects to server via a defined / intentionally limited protocol; to attack AD thru Facade would require control over Server and exploiting the protocol between Facade and Server, current scheme is not designed to provide any security guarantees if more than one component of the scheme is compromised at the same time)


## Excalibur Components

1.  **CA** - Excalibur Certificate Authority issues certificates to other Excalibur components, for security reasons - Excalibur provides CA as a high available cloud service with automatic failover. Excalibur CA is used also for licensing purposes thus cannot be deployed on-premise.
2.  **Server** - provides a persistent network & storage central point, must be reachable by all components, also provides the Management Interface - Dashboard. In Excalibur scheme server acts as a Intermediate CA for issuing certificates to Clients and Tokens.
3.  **Token** - Excalibur uses the smartphone as a security token, that is why we call the smartphone with Excalibur application the Excalibur Token. It is used for interaction with the User - entering authentication factors, showing session history and providing capability to remotely lock / terminate active sessions. Excalibur Token utilizes phone-based biometry and hardware-backed secure element whenever possible.
4.  **Client** - in the context of Excalibur - Client is any end-point where the User logs into utilizing the Token.
5.  **Facade** - Active Directory (AD) integration component, which integrates with AD via Microsoft Directory Replication Service Remote Protocol (MS-DRSR) with fallback to LDAP v3. This component must be installed on at least one Active Directory Domain Controller (ADDC), running under system service or on any Microsoft Windows server joined to domain under group Managed Service Account (gMSA) with sufficient privileges.

## Excalibur Topology for On-premise deployment

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/topology.png">
      <img alt="!Description" src="images/topology.png" />
    </a>
     </div>
</p>

##  Deployment considerations

### Ports

Excalibur utilizes TLS over TCP.

**Server** listens on the following ports:

* **Application server port - 6632/TCP** - must be reachable by all clients and tokens, thus ideally reachable from public Internet.
* **Facade port - 65321/TCP** - must be reachable only from the machine hosting **Facade** component. **Facade** connects to the Excalibur **Server** on this port.
* **HTTPS port - 443/TCP** - used to serve Web management dashboard and static components necessary for integration to web-based systems such as SAML, ADFS, Citrix etc.

> Specified port numbers are default port numbers and can be subject to change.

**Excalibur connects to push notification servers** to send push notifications to registered Tokens. Firewall must be configured to allow this Excalibur Server outgoing communication.

Excalibur uses built-in MariaDB database for storing all the data.

Excalibur Server runs always on the latest stable **Node.js** release at the time of deployment. Excalibur ships with static build of Node.js and with all the required packages pre-packaged - as all packages used are inspected by hand.

Excalibur is shipped as docker swarm stack, thus it is recommended to deploy it on a docker swarm cluster. Excalibur can be deployed on a single node as well, but it is not recommended for production use. Excalibur is designed to be highly available and resilient to failures, thus it is recommended to deploy it on a cluster of at least 3 nodes.

**Pilot deployment HW requirements for the Excalibur Server are**:

| | |
|---|---|
| CPU cores | 8 |
| RAM | 8 GB |
| Disk space | 100 GB |
| OS | Ubuntu LTS / RHEL LTS (min. Maintenance support) |
| Docker runtime | Latest stable release |

**Facade** must be installed on an AD joined server (can be Active Directory server but that is not required) in the domain where the pilot users are and pilot machines are domain-joined. **Facade** does perform cryptographic operations for which the AD Server should have sufficient CPU capacity to accommodate. The AD Server on which **Facade** is installed can be any **Windows Server 2008R2 and newer**. **Facade** is 64 bit only.

Windows is the preferred Client OS.

**Client OS can be any Windows 7 / Windows 2008R2 and newer**. Both 32 and 64 bit OS versions are supported.

**Token support considerations**:

* Android 6 and newer due to native fingerprint support
* iOS 10 and newer
* Hardware biometric sensor is strongly preferred on all devices

## Certificates

All certificates are issued utilizing **Certificate Signing Requests** (CSR).

### Server certificate

* Server certificate is unique for each deployment and is issued by **CA**
* Private key is generated during installation package build process, embedded in the installation package and is known only to **server**. Application vendor does not store the private key in any form.
* Certificate is used for **mutually authenticated TLS, signing the DB entries** and for issuing **token** and **client** certificates, thus acts as an Intermediate CA
* Certificate is accessible to all authenticated components from **server**

### Facade certificate

* Facade certificate is unique for each deployment and is issued by **CA**
* Private key is generated during installation package build process, embedded obfuscated in the *.msi installation package and is known only to **facade**. Application vendor does not store the private key in any form.
* Certificate is used for **mutually authenticated TLS** and for **signing the DB entries**
* Certificate is accessible to all authenticated components from **server**

### Token certificates

#### Built-in certificate

* Built-in token certificate is common for all tokens, is issued by **CA** and is embedded in the mobile application package
* Certificate is **used** only for **first TLS connection** to **server**

#### Issued certificate

* Issued token certificate is unique for each token, is issued by **server** and is stored in the local storage of the mobile application
* Certificate is **used** for **all consecutive TLS connections** to **server**
* Certificate is accessible to all authenticated components from **server**
* Private key is generated during the first mTLS connection to **server** and is known only to **token**

### Client certificates

#### Built-in certificate

* Built-in client certificate is common for all clients, is issued by **CA** and is embedded in the client *.msi installation package
* Certificate is **used** only for **first TLS connection** to **server**

#### Issued certificate

* Issued client certificate is unique for each client, is issued by **server** and is stored in the local storage of the client
* Certificate is **used for all consecutive TLS connections** to **server and to encrypt user credentials** during authentication
* Certificate is accessible to all authenticated components from **server**
* Private key is generated during the first mTLS connection to **server** and is known only to **client**

### User certificate

* User certificate is unique for each user, is issued by **CA** during registration and is stored in the local storage of the token
* Private key is known only to **token** and is HW-backed by secure enclave
* Certificate is **used for signing the DB entries**
* Public key can be obtained by any authenticated component from **server**

## Cryptographic operations

### Signing entries

Signing database entry means converting the DB entry to JSON format, sorting keys alphabetically, generating SHA512 hash from the JSON string and then RSA encrypting it with a private key.

```js
// Convert the database entry to JSON format
json_entry = convert_to_json(database_entry)

// Sort the keys alphabetically
sorted_json_entry = sort_keys_alphabetically(json_entry)

// Generate SHA512 hash from the JSON string
hash = generate_sha512_hash(sorted_json_entry)

// Encrypt the hash with the private key
signature = encrypt_with_private_key(hash, private_key)

// Return the signature
return signature
```

Signatures can be chained creating a signature chain so each entry can be signed by multiple parties.

### Signature verification

Verification of the database entry signature means converting the database entry to JSON format, sorting keys alphabetically, generating SHA512 hash from the JSON string and then comparing it to the RSA decrypted signature with known public key of the signatory for each of the signatures from the signature chain.

```js
// Convert the database entry to JSON format
json_entry = convert_to_json(database_entry)

// Sort the keys alphabetically
sorted_json_entry = sort_keys_alphabetically(json_entry)

// Generate SHA512 hash from the JSON string
hash = generate_sha512_hash(sorted_json_entry)

decrypted_signature = decrypt_with_public_key(signature, public_key)

// Compare the decrypted signature with the generated hash
if decrypted_signature == hash:
    // Signature is valid
    return true

// Not a valid signature
return false
```

**Each certificate** used **is verified against** the **CA chain**.

### Cryptographic parameters

In Excalibur context, data being encrypted is never longer than the key, thus RSA can be used to encrypt the whole data. **Optimal Asymmetric Encryption Padding (OAEP)** is used as the padding scheme for encryption and **Probabilistic Signature Scheme (PSS)** for signatures. By default, all RSA operations use 2048 bit key length and **AES** is utilized with 256 bits key size in **GCM mode**. Where applicable ECC cryptography is used (apple devices), curves used: secp521r1:secp384r1. Default TLS cipher suites: ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-AES256-GCM-SHA384. TLS versions used: 1.2, 1.3.

### Token TLS certificate initialization

![img](./images/token-tls-initialization.png)

[Live diagram](https://mermaid.live/edit#pako:eNqNVNtO20AQ_ZXVPrVqAiQxuVhVJEpEhVT6gGkrVX5Z747DFns33QvgIv69s74QJwS1frJ3zpw5c3Y8T5RrATSmFn57UBxWkq0NK1NF8GHeaeXLDEyqmpMNM05yuWHKEUeYJTf6DtpYph9JAuYeDLFSwOsEGxIaxOsgZyF6qRyYEoRkpiLnZ69hIguwFXMsY_ZAjTyELxhnnQBQohPvhsuli8lnUGCYA0uukzOyMfIeP8gdVIQpQc6T6y36g41JefMlIT8gSzS_A9SplQLupFbEW6nWHzNzvMy8LNxQKsIBpeSSI2MdeId0JJw3WSi1KjQT75sSNpTIY3IdzLfoaDATFTtsnhtgoUqDzBGZ96U3UK8kZpLLVZCOBcnxss5DgJVrBaLFrT41rA3kQbpb7V1fbFcFywyx56SfXGf2BHO2r7hHRKS1HrZ1WkSjcGsuZ8gUiPY72jew5sBs9ND67Bd6-ELQar3Zz9v19ttGBFl9a2vOA83XFn8Hg8cvepqMYCZz3rSNhVY6n33NL4hWb5jYAQ6aKTLEOW3gUDjwuK5B9OCw7naqG5QNXHbnQnJtcPxK_Duq4KJ0FqtwU22CqEJzVtRZbA29ukh4Xugw3wdHf1sZ-_wKD__1k9STId64qWDEBTjeDUxWtbfeb2VnAkT2r2lVGnMKyB3ROUHclXeeFUUV9tot4mpS0RO7nbiWy-KaKaS9hXqHpIoOaIn7iUmBK_MpVEkpUpWQ0hhfBeTMFy6lqXpGaFifSaU4jZ3xMKDNJLQblsY5Kyye4sX81Hrnm8ZP9JHGw9n06OR0Op2MT8aT0SiaLwa0wuPJ4mg8n0aLaDwdRaPZYvQ8oH9qitHR5GQ8P53OovlsMoui6HRAcZni9V41a77e9s9_AZO8_uk)

1. **Token** generates RSA key pair of 2048 bits length for TLS connection and generates certificate signing request (CSR).
2. **Token** connects to **Server** using built-in token certificate issued by **CA** over mutually authenticated TLS (mTLS) Websocket connection and sends CSR with token information (name, udid, system, version, ...) to the **Server**.
3. **Server** sends token information to **Facade** and requests token entry creation.
4. **Facade** generates unique random token ID, creates token DB entry and signs it with **Facade private key**.
    | Token entry | Value | Description |
    |---|---|---|
    | `tokenID` | uint64 | Random ID generated by Facade |
    | `uid` | string | Unique device identifier (This identifier does not identifies device, but installed application) |
    | `name` | string | Token name |
    | `platform` | string | Android, iOS |
    | `certificate` | string | Certificate used for TLS connection |
    | `active` | uint | Active status ( 0 / 1 ) |
    | `signature` | string | Facade signature of the Token DB entry |
5. **Facade** sends signed token DB entry to **Server**.
6. **Server** requests certificate issue from **Intermediate CA** using token ID and CSR.
7. **Intermediate CA** issues certificate from CSR and sends it back to the **Server**. Token ID is used as a unique identifier for the certificate and is stored in the certificate subject.
8. **Intermediate CA** sends issued certificate to the **Server**.
9.  **Server** requests from **Facade** token entry update with issued certificate.
10. **Facade** verifies token entry signature, updates token DB entry with issued certificate and signs it with **Facade private key**.
11. **Facade** sends signed updated token DB entry to **Server**.
12. **Server** stores token DB entry in database with its signature.
13. **Server** sends issued certificate and token ID to the **Token**.
14. **Token** stores issued certificate for company in local storage.
15. **Server** gracefully closes the connection with the **Token**.
16. **Token** reconnects to the **Server** using issued certificate.
17. **Server** gets token ID from subject of authenticated Websocket connection certificate subject and requests token DB entry from database.
18. **Database** returns token DB entry and connection with **Token** is successfully established.

### Client TLS certificate initialization

![img](./images/client-tls-initialization.png)

[Live diagram](hhttps://mermaid.live/edit#pako:eNqNVdtu2zAM_RVBTx2WtM2luRhDgC5BiwLrHup1A4a8yBKdaLWlTJLbeUX_fZQvs12n2AIkiETykDwkxWfKtQAaUAs_M1AcNpLtDEu3iuCHZU6rLI3AbFV5c2DGSS4PTDnCCbNknUhQri-0XhiCefS2PUvmpTfKgUlBSGZysr7sq4nIq22YYxGz0JfHXnzFOBNHhEx46SV38hHIRhrgTpu81Ct_-XC1es9EUOVADDBhiXSW6CdFdPQDTUhsdPoGChNDRBjyvwCVyZN0e3JSHq7vbzaEKVHJQineNc7R8hoUGObAkrvwkhyMfMQDeYC8MFqHd61QbUDSL59C8g2iUPMHQB61UogqtSKZlWr3ITJnqyiTiRtKRTggG7HkiFgIThCO-PvSCtnKE83qgKx3EQfkzjeCRewyJ_xidThy492UOE1qg15ecU3qFTi-x7x4h5s2naKms0DtcBq_4rTBjtucVdiZkhgzKZlGMHK2KgJGDSt3CkStuPlY5lPq-DrpzLV5qv34GJDusGNdmLbI4qzHVguKSGszaDzVKlU_NKVlvhPYkbRe169AQXMsoc1atCBCFe-6Z9it7f1B-Mg6pS1j61NQUP0VDF43IZUmnlTmMlNl59Op-c4KD9ju6g0ua4XjnIoIFbEl4Ki8O23IxPHYq9Gq1KyHs53KxNrgEKT4TOSeTD_x-PSZ_OADSzRnSWHFdtDyXCBqP2VHB7Bxjbl-hqf_GtWiRcQb9fJcFENUcxHlVfXbuXQ6QUT_7Fyl0SiBGCcrJqh4m7mMJUnu3_o96hWoohVu03o1mMX3OJF2D8JvBTqgKT7jTArcIs_eyZYiUgpbGuBfATHLErelW_WCqn6jhLniNHAmgwEt26FaOjSIWWLxFivzXevOmQbP9BcNhvPZ6fnFbDYZn48no9F0sRzQHK8ny9PxYjZdTsez0XQ0X45eBvR3ATE6nZyPFxez-XQxn8yn0-nFgOLOwfrelpuvWIAvfwA6HFpU)

1. **Client** fetches its object from **Active Directory**. Object contains computer information and also objectGUID and objectSid. Computers joined in domain has read access to its object with computer account. Combination of objectGUID and objectSid is unique for each computer and is used to identify computer connected to the **Server**.
2. **Active Directory** returns object to the **Client**.
3. **Client** generates RSA key pair of 2048 bits length for TLS connection and generates certificate signing request (CSR).
4. **Client** connects to **Server** using built-in client certificate issued by **CA** over mutually authenticated TLS (mTLS) Websocket connection and sends CSR with client information (name, uid, objectGUID, objectSid, ...) to the **Server**.
5. **Server** sends client information to **Facade** and requests client entry creation.
6. **Facade** fetches client object from **Active Directory** using objectGUID, objectSid and verifies that object exists and that matches the client information from the **Server**.
7. **Active directory** returns client object to the **Facade**.
8. **Facade** generates unique random client ID, creates client DB entry and signs it with **Facade private key**.
    | Client entry | Value | Description |
    |---|---|---|
    | `clientID` | uint64 | Random ID generated by Facade |
    | `uid` | string | Unique identifier |
    | `name` | string | Client name |
    | `type` | string | Client type ( workstation / web / ... ) |
    | `data` | string | Additional json encoded data ( domain, objectGUID, ... ) |
    | `certificate` | string | Certificate used for TLS connection |
    | `active` | uint | Active status ( 0 / 1 ) |
    | `signature` | string | Facade signature of the Client DB entry |
9.  **Facade** sends signed client DB entry to **Server**.
10. **Server** requests certificate issue from **Intermediate CA** using client ID and CSR.
11. **Intermediate CA** issues certificate from CSR and sends it back to the **Server**. Client ID is used as a unique identifier for the certificate and is stored in the certificate subject.
12. **Intermediate CA** sends issued certificate to the **Server**.
13. **Server** requests from **Facade** client entry update with issued certificate.
14. **Facade** verifies client entry signature, updates client DB entry with issued certificate and signs it with **Facade private key**.
15. **Facade** sends signed updated client DB entry to **Server**.
16. **Server** stores client DB entry in database with its signature.
17. **Server** sends issued certificate and client ID to the **Client**.
18. **Client** stores issued certificate for company in local storage. Clients use Windows registry as local storage. Data is encrypted using built-in windows encryption, that ensures that only user who encrypted the data can decrypt it.
19. **Server** gracefully closes the connection with the **Client**.
20. **Client** reconnects to the **Server** using issued certificate.
21. **Server** gets client ID from subject of authenticated Websocket connection certificate subject and requests client DB entry from database.
22. **Database** returns client DB entry and connection with **Client** is successfully established.

## Policies and Factors

**Policy is a set of rules** specified for an action performed by Excalibur User **which needs to be fulfilled** to allow the action. Policy can specify which factors need to be provided by the user, allows the action to be performed just on some subset of clients, inside specified sets of geofences, and / or at the right time and day of a week.

Policies can contain any of the following rules and their combinations:

1. Factors
    1. Fingerprint
    2. PIN
    3. Face recognition
2. Geofences - subset of geofences where user must be physically located to perform the action
3. Clients - subset of clients on which the action is allowed to be performed
4. Time of day
5. Day of week
6. IP address of the client
7. IP address for the token
8. Additional verification by manager / admin / support center or by peer

When registering, **Token** generates private / public key pairs for each supported factor using HW-backed secure enclave. **Public key** is then signed by **Token** with **userCompanyPrivateKey** and sent to the **Server** to be stored for **Factor Verification**.

Fingerprint **private-public Key** pair is generated in such a way that every future signing of the data with a private key requires a fingerprint to be provided to unlock it.

PIN **privateKey** is only accessible after entering the correct PIN, rate limit is applied both locally and on the **Server**.

Location **privateKey** is used to sign the location sent to the **Server**.

### Factor Verification

When verifying the factor for some intent (see <b><u>Excalibur Actions</u></b>: User Intent) the **factorPrivateKey** is first retrieved from the secure enclave by providing fingerprint or correct PIN, which is then used to sign intent encoded in JSON format (keys sorted alphabetically). Factor signature is then appended to the intent and sent to the **Server** which can verify that signature with **factorPublicKey** for the given user and factor.

When verifying location {latitude, longitude, accuracy} JSON is signed with **locationPrivateKey** and sent to the Server to prove that location was indeed reported from the **Token**.

Every Excalibur action is represented by an intent DB entry which is signed by the **User** with **userCompanyPrivateKey** and sent to the **Server. Server** verifies the intent’s signature and user's right to perform the requested action, then asks the **User** to provide all necessary factors according to the matching security policy.

<table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>User Intent</th><th>Value</th><th>Description</th></tr>
    <tr><td>tokenID</td><td>uint64</td><td>tokenID generated by the Server</td></tr>
    <tr><td>userID</td><td>uint64</td><td>userID from user certificate, verifier userID</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>accountID to use while performing action, 0 for verification</td></tr>
    <tr><td>action</td><td>string</td><td>“registration” / “authentication” / “authorization” / “verification”</td></tr>
    <tr><td>actionToken</td><td>uint64</td><td>actionToken</td></tr>
    <tr><td>targetID</td><td>uint64</td><td>clientID for authentication, userID of initiator for verification</td></tr>
    <tr><td>targetSignature</td><td>string</td><td>userCompany Signature of the target entry ( client, user )</td></tr>
    <tr><td>timestamp</td><td>uint64</td><td>current timestamp</td></tr>
    <tr><td>signature</td><td>string</td><td>userCompany Signature of the user intent</td></tr>
    </table>

Intent authentication factor checking is performed by the intent being signed on the **Token** using the **privateKey** of the Authentication factor used to confirm it. Multiple factors and their combinations are supported which is represented by multiple signatures of the intent. **Server** verifies the intent signature(s), verifies it’s matching the intent being confirmed, signs the intent using **serverPrivateKey**, stores the intent in DB and forwards it to the target component which verifies the intent and policy before executing the performed action.

Policy together with the signed intent and factor signatures of the intent can be then easily verified by each component participating in the processed action, and if just one component fails to verify all the signatures in the signature chain, the action is immediately stopped.

## Excalibur Actions

### Registration

Registration is first action which User needs to perform to be able to perform any other action using Excalibur. During first registration, user certificate is issued and private / public key pairs for factors are created and set for the **Token**. Result of registration are signed user, account, token and factors entries stored in the database creating undisputable bond between these entries.

#### Registration QR code

![img](./images/create-registration.png)

[Live diagram](https://mermaid.live/edit#pako:eNq1VE1v2zAM_SuETg3mdHXifBlDgWJBT-uAtdgORS6yRKfabMmT5K5ukf8-ynbapO6AXuZD4PDjke-R5hMTRiJLmcPfNWqBa8W3lpcbDfTw2htdlxnaje4smXmA7w4tOCWxM1XceiVUxbWHGrhr_UOXCK7PhULtOydqeYi6vrqFkzWWqlCeW_WIEh6NxtEQyQWkG7T3b5WRWfCuuecZd_hmpS8XX4d5eUi75IK_RYvL4L0QXt0jrJVF4Y1tBuD1-Pz8g0g7gYgnWgfSlFxpEBYlWRQvXBcrQqxLiYeWh17wBlzL7VNmP56fVNy5P8ZKwhO2qTzJUjult32vUNVZoQT8wqZXqvt1AT5P4TqM1fmASkW4RxrcVrcgXY97GnlI4DKFS_TiDl0XYLKfxBVya0q4WPdLIccUO857nl3IHiR4AqthkXf2xYUwNUn-v1t7Veed3VncKuct98roLpWmBDSmQ1W5PoZX6EYvTAj-B1qVk5XgBNJKyX1YmyqxHXRPcz__AxZBimeINmiwXa_ZDvt-oUyRMqNIWmnC64n0DXU7GGpEe0rREdjoRbixCMId1Pl2DeG49Ard80JJyI2FeAal0rVvZenytSGNC8w9mBz-gQOKviblqoI3KNvGaDzPgtOYZBMGlmHrc4JrIsIiVqKlT1DSjXsKxTbM32GJG5bSq8Sc14XfsI3eUWi4dzeNFiz1tsaI1ZWk4fcnkaU56UtWOgm3xhz9Z-kTe2DpeDE_PZvN59PJ2WQax8lyFbGGzNPV6WQ5T1bJZB4n8WIV7yL22ELEp9OzyXI2XyTLxXSRJMksYigVzeKqu8vted79BdR-3do)

1. **User** begins registration by entering his domain credentials into **Excalibur UI** on any **client** connected to the **server**.
2. **Client** encrypts user password using known **facade public key** and forwards credentials to **server**.
3. **Server** forwards the received user name (DOMAIN\sAMAccountName) to the **facade** and requests creation of signed user entry.
4. **Facade** fetches user object from Active Directory by sAMAccountName
5. **Active Directory** returns user object to the **facade**.
6. **Facade** generates unique random user ID, creates user DB entry, signs it with **facade private key** and sends it back to the **server**.
    | User entry   | Value   | Description                                     |
    |--------------|---------|-------------------------------------------------|
    | `id`         | uint64  | Random unique ID generated by Facade            |
    | `name`       | string  | User name                                       |
    | `surname`    | string  | User surname                                    |
    | `email`      | string  | E-mail address                                  |
    | `certificate`| string  | User certificate                                |
    | `active`     | uint    | Active status (0 / 1)                           |
    | `created`    | uint64  | Creation timestamp                              |
    | `updated`    | uint64  | Last update timestamp                           |
    | `signature`  | string  | Facade signature of the User database entry     |
7. **Server** forwards the received user name (DOMAIN\sAMAccountName) to the **facade** and requests creation of signed account entry.
8. **Facade** fetches user object from Active Directory by sAMAccountName
9.  **Active Directory** returns user object to the **facade**.
10. **Facade** generates unique random account ID, creates account DB entry, signs it with **facade private key** and sends it back to the **server**.
    | Account entry   | Value  | Description                                                                   |
    |-----------------|--------|-------------------------------------------------------------------------------|
    | `id`            | uint64 | Random unique ID generated by Facade                                          |
    | `clientID`      | uint64 | 0 for Active Directory account, clientID for local account                    |
    | `type`          | string | Account type (Active Directory \| local \| ...)                               |
    | `data`          | string | Additional JSON-encoded account data (dn, objectGUID, manager, memberOf, ...) |
    | `username`      | string | username \| DOMAIN\username \| email \| ...                                   |
    | `active`        | uint   | Active status (0 / 1)                                                         |
    | `created`       | uint64 | Creation timestamp                                                            |
    | `updated`       | uint64 | Last update timestamp                                                         |
    | `signature`     | string | Facade signature of the account DB entry                                      |
11. **Server** requests **facade** to create signed registration entry. Signed user and account entries are sent to the **facade** as part of the request along with encrypted user password.
12. **Facade** verifies received user and account entries signatures and decrypts user password using **facade private key**.
13. **Facade** verifies user credentials against Active Directory.
14. **Facade** generates unique random registration ID, creates registration DB entry, signs it with **facade private key** and sends it back to the **server**. Registration entry contains both user ID and account ID. Registration entry contains also its validity timestamp, after which registration is no longer valid.
    | Registration entry   | Value   | Description                                            |
    |----------------------|---------|--------------------------------------------------------|
    | `id`                 | uint64  | Random unique ID generated by Facade                   |
    | `userID`             | string  | 0 for any user, userID for a specific user only        |
    | `accountID`          | uint64  | Account ID                                             |
    | `creator`            | string  | Registration origin - client / dashboard / ...         |
    | `validUntil`         | uint64  | Validity timestamp - max 24h from creation             |
    | `active`             | uint    | Active status (0 / 1)                                  |
    | `signature`          | string  | Facade signature of the Registration DB entry          |
15. **Server** verifies received entries signatures and stores them in the database.
16. **Server** generates registration QR code containing **companyID, registrationID** and **server FQDN** and sends it back to the **client**.

#### User registration

![img](./images/user-registration.png)

[Live diagram](https://mermaid.live/edit#pako:eNp9Vu9v0zAQ_VcsfwKRbv1F10Zo0rQymAQI1g0kVAk59mW11tjBdsayaf87ZzvtkrbQL-vsu3fv3btL-kS5FkBTauF3BYrDXLJbw4qlIvhhldOqKjIwSxVPMv1AbiwYYqWAJog7bUhFmA038bBkxkkuS6Yccf7qWt-B2r_j_u58LUG5eAlKtGvNP_8kr-ZQyLV0zMhHEORRK3i9j2Q90gLM_SEKIvO3c-ZYxiwcrPTp7Mt-Xu7TLhhn4nDS-wfO1jKrDGrQlTigjwWBZ3vZrnd6-oanTTM5U5YYuJXWGeakVuTbFfHOxGDew-ieS8lVO0SgnHeZOT59JUVCLr7NvyTkHumIG-XkummR0g6IxqYQl9g02oDISgF3ljgd8kiODroVkFwai4bJAghTgkglnUTERwh1rj8tCAcUl0vOHNiWEuu54QRZt6NDqlxHku3jy3lDz_pkkaXkAhxfdVMNrLGKwK45IzfVRBZ6gfU6gAmpsJEJDiPXlXIJKkOh2yJN-y60-cOM6FKMqUFvk92tWPls1ziFncMeFV2E3T505LvtaNuDLgaisUO4f6YuvWTP6HIeOHkzrGNFSf5It0ICBQ5WTUoj77E75A7q10lI7_TOK6hfeGHRD6DAeNfIxx-9jPE7LIPJOK0yir_dBpwvrtpDylLy8fr664Ics1IexzJgIuWGzuU86XoXVCUeqfGAs436s_cL0lXaHqqoJa5c55ycN8r3gj1gyawtVwaXu4XdbViVrSXvWrWdh3_zCa15Qd9x8mYn-gXeblZb3iqENf8aivZ-Ekz6qpFlTfBA5vWmF_4By1fA72w4uQz5m1lsLVK-3cJOwWjVzoJ0V6Dxa1d9Y16O4Ij93ZPCvdjsRxDHXGUg8ropRZifgBImsLHgBbATF4rGkDjwm2q9sOCL2LoqRG8fAwGh6arP-tVe2ro9PdHxlrfhr_aP50jD0_xPUMtr_4RaoAuwy6YVsxmH_yIuFU1oAaZgUuBb98nnLyk-egtY0hS_CshZtXZLulTPGOrfwItacZo6U0FCY_nmJU3TnK0tnuKA_9S68z9Nn-gDTXsnk6P-28lkNOwPR4PBeDpLaI3Ho9nRcDoZz8bDyWA8OJkNnhP6GCAGR6P-cPp2Mu0PZ-P-aDI9SSgIieI_x18K4QfD81-i_MpU)

1. **User** using his **Token** scans the generated **registration QR code** from the **client** user interface.
2. **Token** decodes scanned QR code. Registration QR code contains **companyID, registrationID** and **server FQDN**. **Token** establishes connection to the **server** using **server FQDN** as described in [Client TLS certificate initialization](#client-tls-certificate-initialization).
3. **Token** sends registration ID to the **server** to retrieve registration related database entries.
4. **Server** retrieves stored **registration, user** and **account database entries** using registration ID and also retrieves **token database entry** using token ID of connected **Token**.
5. **Database** returns **registration, user, account** and **token database entries** to the **server**.
6. **Server** forwards **registration, user** and **account database entries** to the **token**.
7. **Token** verifies received entries signatures, displays registration information to the **user** and asks him to confirm the registration.
8. **Token** creates **registration intent** and sends it to the **server**.
    | Registration intent   | Value   | Description                                            |
    |-----------------------|---------|--------------------------------------------------------|
    | `tokenID`             | uint64  | Token ID generated by the Server                       |
    | `userID`              | uint64  | User ID from userCompany certificate                   |
    | `accountID`           | uint64  | Account ID of the registered account                   |
    | `action`              | string  | "registration"                                         |
    | `actionToken`         | uint64  | Registration ID                                        |
    | `targetID`            | uint64  | Registration ID                                        |
    | `targetSignature`     | string  | User signature of the Registration DB entry            |
    | `timestamp`           | uint64  | Current timestamp                                      |
    | `signature`           | string  | User signature of the registration intent              |
9.  **Server** creates registration token, which is JSON object containing **userID** and server **timestamp**. This object is signed with **server private key** and sent back to the **token** along with **registration** database entry.
    ```js
    registration_token = {
        "userID": userID,
        "timestamp": current_timestamp_in_ms()
    }

    stringified = json_stringify(registration_token)
    encrypted_token = encrypt(stringified, server_private_key)
    ```
10. **Token** generates private / public key pair using HW-backed secure enclave and generates certificate signing request (CSR).
11. **Token** creates HTTPS REST API request to the **CA** containing **company ID, registration token** and **CSR**.
12. **CA** verifies **registration token** signature with **server public key** belonging to company specified by **company ID** and also verifies received **registration database entry** with **facade public key** belonging to same company. Using received timestamp in **registration token** and current timestamp, **CA** verifies that registration is still valid. On success, **CA** issues **user** certificate with **user ID** from **registration token** and stores it in the database under **company and user ID**. User ID is also stored in issued certificate subject. **CA** generates random AES password and encrypts user certificate with it. Password used to encrypt user certificate is encrypted with company public key. Both encrypted user certificate and encrypted password are sent back to the **token** along with **company** and **facade** certificates.
13. **Token** forwards **user certificate** and **encrypted password** to the **server**.
14. **Server** decrypts received AES password with **server private key**, using decrypted password decrypts **user certificate** and sends it back to the **token**.
15. **Token** stores **user certificate** under **company ID** in local storage. Signs **registration intent** with **user private key** and sends it back to the **server**. Policy and factor verification is performed as described in [Factor Verification](#factor-verification).
16. **Server** verifies received **registration intent** and requests registration from the **facade**. **Server** sends stored **user, account, registration, token and user certificate** to the **facade**.
17. **Facade** verifies received **user, account, registration and token** entries signatures and verifies that **user certificate** was issued by the **CA**. On success, **facade** updates **user** database entry with received **user certificate**, updates **token** database entry with **user ID** and creates **user_account** database entry signed with **facade private key** which creates link between **user** and **account**
    | UserAccount Entry | Value  | Description                                         |
    |-------------------|--------|-----------------------------------------------------|
    | `userID`          | uint64 | User ID obtained from the certificate               |
    | `accountID`       | uint64 | Account ID obtained during the registration process |
    | `active`          | uint   | Status of the account (0 for inactive, 1 for active)|
    | `signature`       | string | UserCompany's signature of the UserAccount DB entry |
18. **Facade** sends updated and signed **user, registration, token and user_account** database entries back to the **server**. **Facade** also sends user password to the **server** in form of two crypto-parts. First part is encrypted with **facade public key**, stored in database and second part is encrypted with **user public key** and sent to the **server**. Password is product od XOR operation of both parts.
19. **Server** verifies received **user, registration, token, user_account** entries signatures and stores them in the database also with password crypto-part encrypted with **facade public key**.
20. **Server** sends **password crypto-part** encrypted with **user public key** to the **token**, where it is stored in local storage

### Authentication

Every Excalibur Authentication is intent-based, where the User intent is performed by scanning the dynamically changing (by default every 15 seconds, with 90 seconds validity) QR code from the display of the device where he wishes to login to. The QR code contains *companyID, clientID, authenticationToken* and *pairingToken* and by its dynamic nature provides a proximity feature - the user must be physically at the device to be able to scan it as it has limited time validity. As each QR code has validity of 90 seconds and every client generates new QR code after 15 seconds, every client holds FIFO queue of maximum 90/15 = 6 QR codes, thus 6 authentication / pairing token pairs. After authentication factors are successfully verified - password is securely reconstructed at the **Client** and injected into the login process.

### Authentication (Dashboard / WebSDK)

Authentication to Dashboard and WebSDK components (ADFS, SAML, ...) shares the same authentication flow. Authentication is performed by scanning dynamically changing QR code from the display of the device where user wishes to login to. QR code contains *companyID, clientID, authenticationToken* and *pairingToken* and by its dynamic nature provides a proximity feature - user must be physically at the device to be able to scan it as it has limited time validity.

#### Dashboard authentication QR code generation

![img](./images/authentication-qr-web.png)

[Live diagram](https://mermaid.live/edit#pako:eNq9VG2L2kAQ_ivDflIuviRq1FCEo3IthYO7ajk4_LLZTHS5ZNfublpf8L93kqj1TuhBKc2nybw_z-zMngmdIIuYxe8FKoFTyZeG5wsF9PHCaVXkMZqFqjWx3sA3iwasTLBWrblxUsg1Vw4EcAsfM4kkN54whtjon-TerF1RJZeJpvfP0JhiLjPpuJE7TGCnFTav89oy7wzNj7KTq6JcrLAqXApXlXjm4E4a68CUGK2r1aI1mdzYCD7P5w8z6BDUVSfTS3mMsmQm6ydUaLhDC4arROdQuUCHGpBGqiU4_YLnEIqpmolg5rShIIvWSq3ejWqJCG6pA-JNCu7KkMevUI4GGqccQusXifZEZWYRbrMMbBHXszvjs5fI5zJHXThMatU72N9Wa_4m4-aEjOoJI2OEVJvXAI_JS78SExU4VgeeOnoz_oD8hVaJ_SccPxR2BYS4wD_z_CE2nUnON20IK4P9a-IvqL8rsiyVGZ6f2X_jtFo_qVL9BsZMLhVt0Jen-QVs2lJClm5LMgp72p6rHalE5rEcTc5lQvdgXxoWjJjJccEiEhNMeZG5BVuoA7mWt2G2VYJFzhTosWKd0AyP54NFKSeWPEYL-qz1q38W7dmGRa1h2O4OwrAXdIOe7_dHY49tSd0bt4NR2B_3g9Dv-8Oxf_DYrkrht3vdYDQIR91g3O_2wtHQY5hI2rT7-oZVp-zwCxm2kZc)

1. Each **client** (Dashboard or any WebSDK component) makes a request to `/auth/login` **server's** REST API endpoint over secured HTTPS connection in order to log in the user.
2. **Server** generates unique random **authentication** and **pairing tokens**. Tokens are random 64-bit unsigned integers.
3. **Server** stores generated tokens in the memory cache with 15 seconds validity under session ID generated for the **client**.
4. **Server** generates **authentication QR code** containing **companyID, clientID, authenticationToken** and **pairingToken** and sends it back to the **client**. Session information is also sent back to the **client** as cookie.

##### Authentication not-fulfilled / timeout

5. **Client** makes subsequent requests to `/auth/login` **server's** REST API endpoint now with session information stored in the cookie.
6. **Server** subscribe to cache events and waits for user successful authentication. Server waits for 15 seconds for subscription to be triggered.
7. Request times out after 15 seconds
8. **Server** generate new **authentication** and **pairing tokens**
9. **Server** push generated token pair to memory cache under **client** session ID. Maximum number of token pairs stored per session is 6. Token cache acts as a FIFO queue. In case cache already contains 6 token pairs, the oldest one is removed and replaced with the new one, thus invalidating the oldest **authentication QR code**.
10. **Server** generates new **authentication QR code** containing **companyID, clientID, authenticationToken** and **pairingToken** and sends it back to the **client**.

##### Authentication fulfilled

11. **Client** makes subsequent requests to `/auth/login` **server's** REST API endpoint now with session information stored in the cookie.
12. **Server** subscribe to cache events and waits for user successful authentication. Server waits for 15 seconds for subscription to be triggered.
13. Authentication is successful and resulting user information in form of **facade signed JWT** is published via cache to subscribed **server** request.
14. **Server** forwards JWT back to the **client** as response to the `/auth/login` in HTTPS only secured cookie for further authorization during the session.

####  Authenticating user to Dashboard / WebSDK

![img](./images/authentication-web.png)

[Live diagram](https://mermaid.live/edit#pako:eNqdVVtP2zAU_iuWn1otQG8rbTQhIapKoDFtwIaEKk2OfdJaJHZnO4WA-O87dpIqvexlebJ9vnP7zmfnnXItgMbUwp8CFIeZZEvD8oUi-LHCaVXkCZiFqk4S_Up-WjDESgE1iDttSEGYDZbqcM2Mk1yumXLEedODfgZ1aOPedpVJwHXnERKSGP2CUboVFJRoZ57dPpHODHKZSceMfANB3rSC7mFc6-Peg9kcK4gzvoKQ2C8O7SLxxhlzLGEWjlby9fLboV_q3eaMM3EkKBPeesmd3ACZSQOetvIguDu5uPjE45pkzpT1U1ghP5IzJ7UiP-6In1kF5yeIP3Ex6XCdY57yehYRHvj0K-9KzrAOaYjzE7DdVhobkzs_duv2c0iV6gpoPVAkMZmD4ytS-LIY57pQzlYIkYQaMFinMXQb37q4uTYvzAjbeGLDzkioAxQehqirldYWthinfbYviTm7SFFguxXudlErcqlQEAedONxVUcJkyLpIMsnJM5RYBjfl2qFXIIeEnfZTCw6GKaHz_YgWuAF3lJ09pIGM-eA73bbo8mRGTb9R4Pb3dhcqamYZYVav5VaFNcdKOyDam1yEMb9r7K0kuJdpGZqYV_cThc6fbTi5DpSgiFQqTd5qJP2XHoLbf5R7tk9ro4wU02G2X75MZKZhKMyQucI0ZHkcEy3gVkCv0rqqHWk9CURIy5IMRDjDwWFWEL4FlqGbAbJhmRRN2HoEN48PjW5eJF6VRiJGbnByXiMtJYdnAyn2-rFHhm2LrNJN5-bxfv8KXB5Dt0Zo5HLliE7J9u4XnIO1aZFlJcn0cok1SkUjmoPJmRT4Zr97_wXFwDksaIxLASnzcelCfSDUv9_3peI0dqaAiBZrgW3VTzyNU6QGT_HZeNJ6Z0_jd_pK45Pz8Wnv83g8HPQGw35_NJlGtMTj4fR0MBmPpqPBuD_qn0_7HxF9CyH6p8PeYPJ5POkNpqPecDw5jygIiQq8rf4z4Xfz8Rerriu5)

1. **User** using his registered **token** scans the generated **authentication QR code** from the **web browser** screen.
2. **Token** decodes scanned QR code. **Authentication QR code** contains **companyID, clientID, authenticationToken** and **pairingToken**.
3. **Token** requests authentication from **server**.
4. By connected token and its unique ID, server fetches **user** entry token belongs to with associated **accounts** from the database.
5. **Database** returns **user** and **accounts** entries to the **server**.
6. **Server** forwards **account** entries to the **token**.
7. **User** selects account he wishes to use for authentication. This applies only in case that client, user is about to login to, is WebSDK component and account credentials needs to be passed into target authentication subsystem. In case of Dashboard, first account is automatically selected just to preserve used crypto scheme. In order to login to dashboard, no account is needed.
8. **Token** creates **authentication intent** signed with **user private key** and sends it to the **server**. **Token** also sends **token crypto part** encrypted with **facade public key** and authentication secret (random 64-bit unsigned integer), which is AES encrypted with **pairing token**, to the **server**. Authentication intent contains following information:
    | Authentication Intent   | Value   | Description                                        |
    |-------------------------|---------|----------------------------------------------------|
    | `tokenID`               | uint64  | User unique token identifier                       |
    | `userID`                | uint64  | Unique user identifier                             |
    | `accountID`             | uint64  | selected accountID                                 |
    | `action`                | string  | “authentication”                                   |
    | `actionToken`           | uint64  | authenticationToken                                |
    | `targetID`              | uint64  | clientID                                           |
    | `targetSignature`       | string  | User signed Client DB entry                        |
    | `timestamp`             | uint64  | current timestamp                                  |
    | `signature`             | string  | Authentication intent user signature               |
9.  Server fetches all authentication related database entries from the database.
10. **Database** returns **user, account, user_account, token and client** database entries along with **server crypto part**, which was encrypted with **facade public key** during registration process.
11. **Server** verifies received **user, account, user_account, token and client** database entries signatures and requests authentication from the **facade**. Along with all database entries also **server and token crypto part** are sent to the **facade**.
12. **Facade** verifies received **user, account, user_account, token and client** database entries signatures with its **private key**. Verifies **authentication intent** signature with **user public key** stored in **user** database entry. Verifies **target signature** is valid signature of **client** database entry signed with **user private key** and also verifies **targetID** in authentication intent is equal to **clientID** from **client** database entry.
13. **Facade** decrypts both received **server and token crypto parts** using its **facade private key** and XORs them together to get **password** for the account. Verifies that the **user exists** in Active Directory, authenticates their credentials, and checks to ensure the user account is not disabled.
14. After successful verification, JWT token with user information is created and signed with **facade private key**. JWS is then sent back to the **server**.
15. **Server** looks up the **authentication token** in its cache and publishes received JWT token to the **client** via cache as described in [Authentication fulfilled](#authentication-fulfilled).
16. **Server** propagates authentication result to the **token**.

### Authentication (PC client)

Before authentication to users PC can be performed, user must be registered as described in [Registration](#registration).

Registered tokens automatically connect to the **server** over mutually authenticated TLS WebSocket connection using certificates obtained during registration as described in [Client TLS certificate initialization](#client-tls-certificate-initialization).

#### PC client authentication QR code generation

Generating authentication QR codes on user PC is much simpler than in case of Dashboard or WebSDK. The only requirement is to have **Excalibur Client** application installed on the PC. **Excalibur Client** application is used to generate **authentication QR code** containing **companyID, clientID, authenticationToken** and **pairingToken** and display it on the screen. **Authentication QR code** is generated every 15 seconds, with 90 seconds validity. Like in case of Dashboard or WebSDK, **authentication** and **pairing tokens** are random 64-bit unsigned integers.

The reason why in this case **authentication QR code** is generated on the PC and not obtained from the **server** is that the PC also has to support offline scenario where the **server** is not available. In this case, the **client** is able to generate **authentication QR code** on its own and perform authentication with the **Token** even without the **server**.

####  Authenticating user to PC client

![img](./images/authentication-pc.png)

[Live diagram](https://mermaid.live/edit#pako:eNqdVW1P2zAQ_iuWP1EtQN8obTQhITomJDYxYJuEKk2OfWktEjuzHSAg_vvOTtKFtuzDqn6IfXfP3T332H6hXAugMbXwuwTFYS7Z0rB8oQj-WOm0KvMEzELVO4l-It8tGGKlgMaJO21ISZgNlnqzYMZJLgumHHHedKvvQW3buLedZRLwe-_qrFd7gBLdhPMvd2RvDrnMpGNGPoMgz1pBbxvOergbMA-76hCJt86ZYwmzsDPT5enX7bjUh50zztqOu0YmvPWUO_kAZC4NeDaqLXClHRAjlytHdEp43PbMtVIYYonTxIa6SWmlWpL89vLmY2IOT35CcqP5Pax9pVYE_xapcGXRJsi0LsgnjK_I4Aih0FnY2sT3T04w42dQYJgDi75Lqcgh9iGNz-X8bEIypgQR0hYZq6yf_gprlJyFnN-uidfKVmsO4T8gfi0LztS_I_k--u-7mOxxnSOF1cU8Ijyw4b98aFNaXZftddLYmFx7oVq3mUOqVNeO1juKJCbn4PgK6cSyGOe6VK4hRCShBgTbaw29NrYp7lybR2aEbSOxYWckNACld0Ovs5XWFtY-OEPMFohM8Ui8rfBtF80ZWirU8lYnDlc1ShAdKcokk5zcQ4VlcFMVDqMCOSSstBdkCDA4QJ1vIqIaDLid7Gx4GsiYB3_TbYcuT2bU9hsFbn-tV6GidpZRK-e_FfY6R0F7k4sQ80pjbxXBtUyr0MR5faPwFfB7G3YuAiX-AKTS5J1G0vf0EML-o9zDTVpbZaSYDrP98GUiMy1DYYbMlaYly_sx0XFcC-hJWle3I60nwR80lmQg1icPpyR8CyzDMAPkgWVStLDNCJp7Y6ckCmbtozaio2U8l6ebI7ZlVqulVX83cdSoZfNA7ER5526rxV1yDtamZZZV_sZZYoFS0YjmYHImBb45Lz5-QRE4hwWN8VNAyjwuXahXdPXvz02lOI2dKSGiZSFQns0TReMU68VdvETutH6zpvELfaLx_vHkoH80mYyG_eFoMBhPZxGtcHs0OxhOJ-PZeDgZjAfHs8FrRJ8DxOBg1B9OjybT_nA27o8m0-OIgpCoxy_1Oxmey9c_Bbxvfw)

1. Each client PC client periodically generates **authentication QR code** containing **companyID, clientID, authenticationToken** and **pairingToken** and displays it on the screen. **Authentication QR code** is generated every 15 seconds, with 90 seconds validity. Like in case of Dashboard or WebSDK, **authentication** and **pairing tokens** are random 64-bit unsigned integers.
2. **User** using his **Token** scans the generated **authentication QR code** from the **client** screen.
3. **Token** decodes scanned QR code. **Authentication QR code** contains **companyID, clientID, authenticationToken** and **pairingToken**.
4. **Token** requests authentication from **server**.
5. Based on connected token and its ID, server fetches **user** entry, token belongs to and also user associated **account** entries from the database.
6. **Database** returns **user** and **accounts** entries to the **server**.
7. **Server** forwards **accounts** entries to the **Token**.
8. **User** selects account he wishes to use for authentication (optional feature).
9. **Token** creates **authentication intent** and sends it to the **server**. Intent is signed with **user private key**.
10. **Token** also sends **token crypto part** encrypted with **facade public key** and authentication secret (random 64-bit unsigned integer) AES encrypted with **pairing token** to the **server**.
11. Server fetches all authentication related database entries from the database.
12. **Database** returns **user, account, user_account, token and client** database entries along with **server crypto part**, which is encrypted with **facade public key**.
13. **Server** verifies received **user, account, user_account, token and client** database entries signatures and requests authentication from the **facade**. Along with all database entries also **server and token crypto part** are sent to the **facade**.
14. **Facade** verifies received **user, account, user_account, token and client** database entries signatures with its **private key**. Verifies **authentication intent** signature with **user public key** stored in **user** database entry. Verifies **target signature** is valid signature of **client** database entry signed with **user private key** and also verifies **targetID** in authentication intent is equal to **clientID** from **client** database entry.
15. **Facade** verifies **user** exists in Active Directory, verifies his credentials and checks if user is not disabled.
16. After successful verification, **facade** decrypts both received **server and token crypto parts** using its **facade private key** and XORs them together to get **password** for the account. Password is then encrypted with **client public key** and sent back to the **server**.
17. **Server** forwards all authentication related database entries, password encrypted with **client public key** and **authentication secret** to the **client**.
18. **Client** looks up the **pairing token** in its queue of 6 authentication / pairing token pairs by **authentication token** received in signed **authentication intent**. Uses **pairing token** to AES decrypt received **authentication secret**. Secret is then stored in encrypted local storage under user ID. This secret is used to perform offline (OTP) authentication in case **server** is not available. For offline authentication to work, successful online authentication must be performed first.
19. Client as every other Excalibur component verifies received database entries signatures, on success decrypts received password with its **private key** and injects credentials into OS authentication subsystem.

####  Authenticating user to PC client (offline)

In case PC client or token is not connected to the server for some reason, Excalibur supports offline authentication using OTP. OTP is generated by the **Token** using **authentication secret** obtained during online authentication and needs to be entered by the user into the PC client.

> Offline authentication is configurable feature and can be disabled via security policies.

![img](./images/authentication-pc-offline.png)

[Live diagram](https://mermaid.live/edit#pako:eNp9U01T2zAQ_Ss7OrXTBOIkmMTT4QKdDgcGCvTS8UWR1omKvXL10eJm8t9Z2SkN0KlP8r7d1dv3tFuhrEZRCI8_IpLCCyPXTjYlAX8yBkuxWaEraYis7CN89ejAG437JBWsgwjS98gQbKULRplWUoCQoHv7gPQWUwk7rw1SeAu2PXpzPiBI-g-L2toWPv1E10F2Ah6VJe0HSI3PzlQBn5HQyYCec9eG4JgbG2doDSER-bhyx2eSNGjj21p2Po26YRJGyWAswZdbSMK8uTlw-w_cf9BASfp_pRpz_jgU8E7ZhmfqLi9GoPpx0ymV7qkNvPz7oY5sQHBmvQlgK-D6Xj74JU3wULHc6INc1cZvUPN1RKjS5f1YCX4lSkw0uMv5xlqP7JiyMRljIXp8Lno5yAERy0onEtdVVRtCaG1tVAccNVU3lA-PQG1QPfg-Yihg8tdSZVzzV7xw6M31_c1erAOerO4thq5FWO8TdUp8Ye-VDHyXP4wz0DJySd9ZCw_KoU7DyNoDc7FwfffaKR9XvvMBm39p3j6bHJVC76tY1116TGumY0iMRIOukUbz7mxTg1Jw8wZLUfBRYyVjHUpR0o5T0x7ddaREEVzEkYit5rH2qyaKiklylN_HN2tf_ItiKx5FMT7NjyYneT6bTqazLJsvliPRcXi2PJou8vlyPs2zeXa6zHYj8btvkR3NJtPFSb6YTJfzySxfnI4EasMmXQ373q_97gku-lGZ)

1. Like in case of online authentication, each PC client generates **authentication QR code** even when connection to server cannot be established. **Authentication QR code** contains **companyID, clientID, authenticationToken** and **pairingToken** and is displayed on computer screen. Like in all cases above, **authentication** and **pairing tokens** are random 64-bit unsigned integers.
2. **User** using his **Token** scans the generated **authentication QR code** from the **client** screen.
3. **Token** decodes scanned QR code. **Authentication QR code** contains **companyID, clientID, authenticationToken** and **pairingToken**. Every **Pairing token** also contains required OTP code length. Length of OTP code is function of number of user, which uses the same PC and number of failed OTP attempts.
4. If connection to server is not established, token waits for connection 5 seconds and then starts offline authentication process. Asks user to choose account he wishes to use for authentication. In case only one account is registered, it is automatically selected. After this step, authentication process is the same as in case of online authentication, but policies verification, factor checks and intent confirmation is done locally on the token against cached data during online authentication.
5. In case of successful authentication, token generates OTP code of required length and displays it on the screen. OTP code is generated as follows. Selected **account ID** is XORed with stored **authentication secret** and result is XORed again with **authentication token**. Resulting value is then shortened and base 60 encoded for better readability. OTP code is then displayed on token screen.
6. **User** enters displayed OTP code into the **client** and submits authentication.
7. As described in [Authenticating user to PC client](#authenticating-user-to-pc-client), **client** during online authentication stores account credentials in its secure local storage. After OTP is entered, client iterates over all stored credentials and all generated authentication / pairing token pairs and generates OTP codes same way as **token**. In case no match is found, client remembers failed OTP attempt and increases retry timeout, before entering OTP code again. This failed attempts also increases the length of OTP code, which is generated by the token. Failed attempts are remembered in hour intervals, and are reset after 24 hours.
8. If generated OTP code matches entered OTP code, **client** decrypts account password stored in its secure local storage and injects credentials into OS authentication subsystem and user is logged in.


<!-- #### Getting/Setting Credentials

1.  If the password is not correct, it’s expired or there were no crypto parts (server or token) present in the **Authentication** request, **client** proceeds by asking the **User** for the current password for the account (and new one in case of expired password). **Client** then verifies the current password submitted by the **User** (and sets the new password if it was expired). Domain, username and password encrypted by **facadePublicKey** are then sent to the **Server** and **User** is being logged in.
2.  **Server** forwards the received data to the **Facade**.
3.  **Facade** decrypts the password using its **facadePrivateKey**, verifies the credentials for the account against Active Directory and generates random S which is then XORed with the password P so we get T (P = S ⊕ T). **Facade** then encrypts the token crypto part T with **userCompanyPublicKey** and sends it together with S to the **Server**.
4.  **Server** then stores crypto part S for the account in **DB** and forwards encrypted token crypto part T to the Token.
5.  **Token** then decrypts encrypted T using its **userCompanyPrivateKey** and stores it securely.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image4.png">
      <img alt="!Description" src="images/image4.png" />
    </a>
     </div>
</p> -->

#### Dynamic Passwords

When Dynamic passwords are enabled, the user passwords are changed automatically after the last active session is terminated, effectively creating a system using random One-Time Passwords (OTPs). While there are parallel sessions of a single user on different devices, the password for that user cannot be changed to avoid SSO-related complications.

![img](./images/dynamic-password.png)

[Live diagram](https://mermaid.live/edit#pako:eNqNVE1v2kAQ_SurPQXVEAzEgFUhRaCckrQKTQ-RpWq9Ozarwi7djzSA8t876w9K5Rzqkz3vzZvdNzM-Ua4F0JRa-OVBcVhJVhq2yxTBh3mnld_lYDJVR3L9Rp4tGGKlgIbEnTbEE2YrpA7umXGSyz1TjrgAfdM_QXUxHrDlVoJyXXBfoV-XNQJKXJ5i9fBCrlawk1vpmJFHEOSoFfS6MjaorMG8fnQ4kQd0xRzLmYUPK93fPnbzipB2xzhrbbgEmQjoLXfyFchKGggWHTrivr9Y7HlK7nWpvSNf1sSCtVK3PnHEEX7UThYSbIsSvmGqbMoGziebkue9YA45vmpOQ7QOYzVPaQfEyHLjiC4IJtSGEAEOT2cRJ8YrJVV5zi5CW4Mc41z7tkE2FBR5Su7A8U1DUIJIFGmItmaKvI_cPta6CqyohaMq6cf5y4XR6F2oFyl5CuNocQSYtb-1Ec2dP-fmevH_agWqodh3MLWBOGWmMlKWijlvwLY8JDKRkmVVxZ7LXsDVPSpxco0WVeZxc9g7HTpve9nf6W6vglnBqLY1naRmf5S4SHChM0rY-h4dMkI0ojswOyYFru0phDPqNrCDjKb4KqBgfusymql3pIYVXh8Up6kzHiLqq8M0W07Tgm0tRnFqX7T-55umJ_pG0_40GQxvkmQ8Go7GcTyZzSN6wPB4PhjNksl8MkriSTydx-8RPVYS8WA8HM1uktlwNJ8Mx8lsGlEQEjfgof7VVH-c9z_PrndO)

1. **User** terminates / logout their OS session.
2. **Client** service application gets notified from the OS about the session termination.
3. **Client** notifies the **server** about the session termination by propagating its current state.
4. **Server** detects no more active sessions for the **user** and fetches **user** related database entries from the database.
5. **Database** returns **user, account, user_account and token** database entries to the **server**.
6. **Server** verifies received entries and requests password change from the **facade**.
7. **Facade** verifies received **user, account, user_account and token** database entries signatures with its **private key**.
8.  **Facade** generates **new random password**. Generated password follows password policy defined in Active Directory and requirements for its complexity are validated with `NetValidatePasswordPolicy()` API (Password policy cannot be configured in Excalibur and is always inherited from Active Directory in order to prevent policy violation / mismatch between the both systems). Password is then XORed with a randomly generated **server crypto part**. **Token crypto part** is calculated as XOR of **server crypto part** and **password**. Password for the account is then changed by the **facade** directly in Active Directory, **token crypto part** is encrypted with **user public key** and **server crypto part** is encrypted with **facade private key**.
9.  **Facade** both **server and token crypto parts** are sent to the **server**.
10. **Server** updates **server crypto part** in **database**
11. **Server** sends encrypted **token crypto part** to the **token**. **Token** decrypts crypto part with its **user private key** and stores it securely in its secure storage. In case **token** connection is not established, crypto part is cached in **database** until next **token** connection, when it gets synchronized.

### Authorization

Every Excalibur Authorization is push notification based, for example, VPN-login where username needs to be entered will trigger a push notification to the **Token** of the User specified by the username. On the **Token**, the User is asked to confirm the given action with the exact specification of what is being confirmed and authentication factors are requested. RADIUS is the primary use case of Excalibur Authorization. In these cases, no password is reconstructed as no password is required.

1.  **Authorization** starts by any supported component (for example RADIUS integration component) requesting access on behalf of **User’s** account. **Facade** receives the authorization request, generates *authorizationToken* and forwards it together with account and component info to the **Server**.
2.  **Server** fetches accountID for the account, componentID for the component, verifies authorization request of the component, compares it against policy and sends *authorizationToken*, accountID and component entry to the **Token** via Push message or via TLS connection if the **Token** is currently connected.
3.  **Token** receives the authorization request and displays Authorization dialog (containing Account and Component information) for the User with Cancel and Confirm options. After confirming **Token** generates Authorization Intent, sings it with *userCompanyPrivateKey* and sends it to the **Server**.

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>Authorization Intent</th><th>Value</th><th>Description</th></tr>
    <tr><td>tokenID</td><td>uint64</td><td>tokenID generated by the Server</td></tr>
    <tr><td>userID</td><td>uint64</td><td>userID from userCompany certificate</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>selected accountID</td></tr>
    <tr><td>action</td><td>string</td><td>“authorization”</td></tr>
    <tr><td>actionToken</td><td>uint64</td><td>authorizationToken</td></tr>
    <tr><td>targetID</td><td>uint64</td><td>componentID</td></tr>
    <tr><td>targetSignature</td><td>string</td><td>userCompany Signature of the Component entry</td></tr>
    <tr><td>timestamp</td><td>uint64</td><td>current timestamp</td></tr>
    <tr><td>signature</td><td>string</td><td>userCompany Signature of the authentication intent</td></tr>
    </table>

4.  **Server** then verifies the Authorization Intent, performs **factors verification** against matching authorization policy and if successful forwards verified Authorization Intent to the **Facade**.
5.  **Facade** again verifies the intent and then sends Access-Granted reply to the Component.

<p style="color:#0070c0">Supported components can also communicate with the <b>Server</b> instead of <b>Facade</b>. In that case, some steps in the flow change as follows:

<ol style="color:#0070c0"><li><b>Authorization</b> starts by any supported component (for example RADIUS integration component) requesting access on behalf of <b>User’s</b> account. <b>Server</b> receives the authorization request, generates <i>authorizationToken</i>, associates it with received account and component info, and proceeds with the regular step 2.</li></ol>

<ol start="5" style="color:#0070c0"><li><b>Facade</b> again verifies the intent and then sends Access-Granted reply to the <b>Server</b>.</li>
<li><b>Server</b> forwards Access-Granted to the Component.</li></ol>
</p>

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image6.png">
      <img alt="!Description" src="images/image6.png" />
    </a>
     </div>
</p>

RSA SecurID is just a specific variation of this scheme where Excalibur AD Facade acts as a RADIUS client and communicates utilizing the RADIUS protocol with RSA SecureID server acting as a RADIUS server. As part of the authorization a dialog is opened asking the user to enter the OTP token from the RSA HW token which is then checked via Excalibur AD Facade against the RSA SecureID server.

### Verification

Verification is a special action where the User (Verifier) is confirming another User's’ (Initiator) identity directly from his mobile phone, either by scanning a QR code of the initiator phone or by receiving a push notification or using the Management Dashboard. Verification can be configured as a required action for every policy violation, it can be used for PIN reset, registration or login with policy violation. The verifier confirms the action using his authentication factors and signs the action with his signature. Every policy change is also understood as verification of the change by an Admin.

1.  **Verification** starts by a) making any relevant changes via Excalibur Dashboard (setting new policies, creating geofences, allowing access for **User**) or b) by some **User** performing action (on Initiator’s token) which is not allowed without further verification (Verification request might be sent to manager or Service desk operator via push message or TLS connection) or c) by scanning verification QR by verifier. **Server** creates Verification DB entry containing the data which is to be verified (policyID, userID - initiator) and sends it with signed related entries (User entry, Policy Entry) to Verifier’s token.

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>Verification DB Entry</th><th>Value</th><th>Description</th></tr>
    <tr><td>verificationID</td><td>uint64</td><td>verificationID generated by the Server.
    <tr><td><br><br><br>...</td><td></td><td>Each entryID related to verification: <br><br>policyID,<br>userID,<br>violation,<br>etc...</td></tr>
    <tr><td>timestamp</td><td>uint64</td><td>current timestamp</td></tr>
    <tr><td>signature</td><td>string</td><td>Server Signature of the Verification DB Entry</td></tr>
    </table>

2.  Verifier’s token verifies (signature of) each related entry and then displays the content of verification (information about user, details regarding the policy and action which is to be performed) and asks for user’s confirmation. When confirmed, Verifier’s token generates verification intent, signs it and any updated DB entry with its **userCompanyPrivateKey**, and sends it to the **Server**.

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>Verification Intent</th><th>Value</th><th>Description</th></tr>
    <tr><td>tokenID</td><td>uint64</td><td>tokenID generated by the Server</td></tr>
    <tr><td>userID</td><td>uint64</td><td>userID from userCompany certificate</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>0</td></tr>
    <tr><td>action</td><td>string</td><td>“verification”</td></tr>
    <tr><td>actionToken</td><td>uint64</td><td>verificationToken</td></tr>
    <tr><td>targetID</td><td>uint64</td><td>verificationID</td></tr>
    <tr><td>targetSignature</td><td>string</td><td>userCompany Signature of the Verification DB entry</td></tr>
    <tr><td>timestamp</td><td>uint64</td><td>current timestamp</td></tr>
    <tr><td>signature</td><td>string</td><td>userCompany Signature of the authentication intent</td></tr>
    </table>

3.  **Server** then verifies the verification intent, performs **factors verification** against matching authentication policy and it verifies the action of the Initiator or updates the DB entry.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image1.png">
      <img alt="!Description" src="images/image1.png" />
    </a>
     </div>
</p>

### Factor reset

Registered Users have an option to reset their authentication factors on their Tokens. Firstly, authentication factors are verified based on the security policy and if it succeeds, User proceeds to set new factors.

1.  **User** begins the factor reset procedure by clicking “Factor reset” button in his registered **Token**. **Token** then generates Factor Reset Intent and sends it together with factorType to the **Server**.

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>Factor reset Intent</th><th>Value</th><th>Description</th></tr>
    <tr><td>tokenID</td><td>uint64</td><td>tokenID generated by the Server</td></tr>
    <tr><td>userID</td><td>uint64</td><td>userID from userCompany certificate</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>0</td></tr>
    <tr><td>action</td><td>string</td><td>“reset”</td></tr>
    <tr><td>actionToken</td><td>uint64</td><td>flowID</td></tr>
    <tr><td>targetID</td><td>uint64</td><td>tokenID</td></tr>
    <tr><td>targetSignature</td><td>string</td><td>userCompany Signature of the Token DB entry</td></tr>
    <tr><td>timestamp</td><td>uint64</td><td>current timestamp</td></tr>
    <tr><td>signature</td><td>string</td><td>userCompany Signature of the factor reset intent</td></tr>
    </table>

2.  **Server** verifies the factor reset intent, performs **factors verification** against matching factor reset policy and if successful, asks a token to set up a new factor.
3.  After the user provides a new factor (PIN,Fingerprint) **Token** generates privateKey, **publicKey** pairs for the factor using HW-backed secure enclave. **PublicKey** is then signed by **Token** with **userCompanyPrivateKey** and sent to the **Server**.
4.  **Server** verifies the signature and stores the **publicKey** for updated factor.

## Further materials

[Excalibur TRESK Whitepaper](../../whitepapers/excalibur-tresk-whitepaper/README.md)

[Excalibur FAQ](../../faq/excalibur-faq/README.md)
