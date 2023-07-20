# Excalibur Whitepaper

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Introduction

**Excalibur utilizes** the user’s **smartphone** to act **as a secure hardware token for** any and all **authentication and authorization** needs.

The ultimate goal is to move all forms of authentication and authorization away from passwords, replace them seamlessly with smartphone-based strong but user friendly multi-factor authentication. Excalibur's unique value is in providing backward compatibility with all the applications, Operating Systems (OS) and services used today thus creating a bridge between the password-based present and password-free future.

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
-   **Security perspective** – even if any single Excalibur component is fully compromised, the system function must not be affected, this is accomplished by distributed storage of credentials (an XOR random scheme, protecting data at rest) and a distributed PKI scheme providing means to verify authenticity of each action and event in a distributed manner, where every action has to be signed and verified by multiple separate components - meaning that even if Excalibur Server would be totally compromised attacker would not be able to gain access to any Client or impersonate any Token.


## Excalibur Components

1.  **CA** - Excalibur Certificate Authority issues certificates to other Excalibur components, for security reasons - Excalibur provides CA as a high available cloud service with automatic failover. Excalibur CA is used also for licensing purposes thus cannot be deployed on-premise.
2.  **Server** - provides a persistent network & storage central point, must be reachable by all components, also provides the Management Interface - Dashboard. In Excalibur scheme server acts as a Intermediate CA for issuing certificates to Clients and Tokens.
3.  **Token** - Excalibur uses the smartphone as a security token, that is why we call the smartphone with Excalibur application the Excalibur Token. It is used for interaction with the User - entering authentication factors, showing session history and providing capability to remotely lock / terminate active sessions. Excalibur Token utilizes phone-based biometry and hardware-backed secure element whenever possible.
4.  **Client** - in the context of Excalibur - Client is any end-point where the User logs into utilizing the Token.
5.  **Facade** - Active Directory (AD) integration component, which integrates with AD via Microsoft Directory Replication Service Remote Protocol (MS-DRSR) with fallback to LDAP v3. This component must be installed on at least one Active Directory Domain Controler (ADDC), running under system service or on any Microsoft Windows server joined to domain under group Managed Service Account (gMSA) with sufficient privileges.
6.  **Company** - means organization in which all the components (Server, Token, Client, Facade) are deployed.
7.  **User** - is the end-user which is using Excalibur to Authenticate, Authorize or Verify.

## Excalibur Topology

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image3.png">
      <img alt="!Description" src="images/image3.png" />
    </a>
     </div>
</p>

##  Deployment considerations

Excalibur utilizes TLS over TCP. **Server** listens on the following ports:

1.  **Application server port - 6632/TCP** - must be reachable by all clients and tokens, thus ideally reachable from public Internet.
2.  **Facade port - 65321/TCP** - must be reachable only from the machine hosting **Facade** component. **Facade** connects to the Excalibur **Server** on this port.
3.  **HTTPS port - 443/TCP** - used to serve Web management dashboard and static components necessary for integration to web-based systems such as ADFS, Citrix etc.

Specified port numbers are default port numbers and can be subject to change.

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

**Facade** must be installed on an Active Directory Server in the domain where the pilot users are and pilot machines are domain-joined. **Facade** does perform cryptographic operations for which the AD Server should have sufficient CPU capacity to accommodate. The AD Server on which **Facade** is installed can be any **Windows Server 2008R2 and newer**. **Facade** is 64 bit only.

Windows is the preferred Client OS.

**Client OS can be any Windows 7 / Windows 2008R2 and newer**. Both 32 and 64 bit OS versions are supported.

**Token support considerations**:

1.  Android 5.0 is the oldest supported version
2.  Android 6 and newer are preferred due to native fingerprint support
3.  iOS 10 and newer
4.  Hardware biometric sensor is strongly preferred on all devices

## Certificates

1.  **Server certificate**
    1.  issued by **CA**, included in the installation package
    2.  unique for each company
    3.  privateKey is known only to **Server**
    4.  used for mutually authenticated TLS and for **Signing the DB entries** 
    5.  publicKey can be obtained by any authenticated component from **Server**

2.  **Facade certificate**
    1.  issued by **CA**, included in the installation package
    2.  different for each company
    3.  privateKey is known only to **Facade**
    4.  used for mutually authenticated TLS and for **Signing the DB entries**
    5.  publicKey can be obtained by any authenticated component from **Server**

3.  **Token certificate**
    1.  built-in - used for **first** TLS connection to **Server**
    2.  issued - issued by **Server**, used for all consecutive TLS connections to **Server**
    3.  both built-in and issued certificate private keys are known only to **Token**

4.  **Client certificate**
    1.  built-in - used for **first** TLS connection to **Server**
    2.  issued - issued by **Server**, used for all consecutive TLS connections to **Server**
    3.  Used for encrypting / decrypting Token cryptopart
    4.  publicKey can be obtained by any authenticated component from **Server**
    5.  both built-in and issued certificate privateKeys are known only to **Client**

5. **User certificates**
    1. **userCompany** certificate
    2. issued by **CA** during registration
    3. privateKey is known only to **Token**
    4. used for **Signing the DB entries**
    5. publicKey can be obtained by any authenticated component from **Server**

### Cryptographic operations

**Signing the DB entry** means converting the DB entry to JSON format (sorting keys alphabetically), generating SHA512 hash from the JSON string and then RSA encrypting it with a private key.

**Signature = RSA_Private_Encrypt**(privateKey, **SHA512(JSONsort** (DB entry)))

Signatures can be chained creating a signature chain so each entry can be signed by multiple parties.

**Verification of the DB entry signature** means converting the DB entry to JSON format (sorting keys alphabetically), generating SHA512 hash from the JSON string and then comparing it to the RSA decrypted signature with known public key of the signatory for each of the signatures from the signature chain.

**Each certificate** used **is verified against** the **CA chain**.

**Encryption / Decryption using RSA** - in Excalibur context, data being encrypted is never longer than the key, thus RSA can be used to encrypt the whole data. **Optimal Asymmetric Encryption Padding (OAEP)** is used as the padding scheme. By default, all RSA operations use 2048 bit key length.

All certificates are issued utilizing **Certificate Signing Requests** (CSR).

**AES** is utilized with 256 bits key size.

### Token TLS certificate initialization

#### Certificate issue flow

[![](https://mermaid.ink/img/pako:eNqNVMtu20AM_BVC18bIXSgMpDFSBGh7sNz24gu1S9lbS7vuPpIKQf69pB6R_Ahan2TtcDicHfElU05TlmeBfieyilYGdx6brQX-YYrOpqYkv7X9myP6aJQ5oo0QAQNs3IGGs9L9gYL8E3kIRtNlQZCCHnF5qFBOH20k35A26Fu4v7uE6VJgK4xYYrjSo5LjB1Q4CiCrR_FxsVzGHD6TJY-RAqyLOzh688R_4EAtoNVwX6wn9IeQQ7P5UsBPKgunDsQ6nbWkonEWUjB297H0t8symToujAVFLKUyihl7liAsVQ5r8TewaeIXi4omtqA8oTD10Iqh1Vxej03WcCk8rkQed4PbZVfHgGB2lvSAW30SWt_2kGcT9y7FS0HVgtsseK5iXtwLmklWeK55xgQmhERTowHRS5wcVMhMQnQ-0oyqs6_j4Go2MKTyF9v7RjCI3ZzXnbr7_ahF1om5HemV8TuTf5Dn12-ChhLxE2Pyw2gyzGh16jpocPYdH0fAdT91ycDoPF09F6Y4Dsk-XJc-xLdHBSELJ5dSOc_pbPgzaMVJEwO3Ub49iqzaKay7KtzRrC8T3tdOgnw141NnnvQbPf_X19ClQ79zW-LEA0U1hqZsh5ufj3KSAl3-M7LWcVFNVQRXAQO_ppiwrlvZYHsBqu5uJrVT7AaywAulNmFP3bbIbrKG9xAazavxRXpsMyZqaJvl_KjRH7bZ1r4yTnZk0VqV5dEnusn6HAxrNMsrrAO9_gWDddeE?type=png)](https://mermaid.live/edit#pako:eNqNVMtu20AM_BVC18bIXSgMpDFSBGh7sNz24gu1S9lbS7vuPpIKQf69pB6R_Ahan2TtcDicHfElU05TlmeBfieyilYGdx6brQX-YYrOpqYkv7X9myP6aJQ5oo0QAQNs3IGGs9L9gYL8E3kIRtNlQZCCHnF5qFBOH20k35A26Fu4v7uE6VJgK4xYYrjSo5LjB1Q4CiCrR_FxsVzGHD6TJY-RAqyLOzh688R_4EAtoNVwX6wn9IeQQ7P5UsBPKgunDsQ6nbWkonEWUjB297H0t8symToujAVFLKUyihl7liAsVQ5r8TewaeIXi4omtqA8oTD10Iqh1Vxej03WcCk8rkQed4PbZVfHgGB2lvSAW30SWt_2kGcT9y7FS0HVgtsseK5iXtwLmklWeK55xgQmhERTowHRS5wcVMhMQnQ-0oyqs6_j4Go2MKTyF9v7RjCI3ZzXnbr7_ahF1om5HemV8TuTf5Dn12-ChhLxE2Pyw2gyzGh16jpocPYdH0fAdT91ycDoPF09F6Y4Dsk-XJc-xLdHBSELJ5dSOc_pbPgzaMVJEwO3Ub49iqzaKay7KtzRrC8T3tdOgnw141NnnvQbPf_X19ClQ79zW-LEA0U1hqZsh5ufj3KSAl3-M7LWcVFNVQRXAQO_ppiwrlvZYHsBqu5uJrVT7AaywAulNmFP3bbIbrKG9xAazavxRXpsMyZqaJvl_KjRH7bZ1r4yTnZk0VqV5dEnusn6HAxrNMsrrAO9_gWDddeE)

1. **Token** generates RSA key pair for TLS connection and generates certificate signing request (CSR).
2. **Token** connects to **Server** using built-in token certificate issued by **CA** over mutually authenticated TLS (mTLS) Websocket connection and sends CSR with token information (name, udid, system, version, ...) to the **Server**.
3. **Server** sends token information to **Facade** and requests token entry creation.
4. **Facade** generates unique random token ID, creates token DB entry and signs it with **Facade private key**.
5. **Facade** sends signed token DB entry to **Server**.
6. **Server** requests certificate issue from **Intermediate CA** using token ID and CSR.
7. **Intermediate CA** issues certificate from CSR and sends it back to the **Server**. Token ID is used as a unique identifier for the certificate and is stored in the certificate subject.
8. **Intermediate CA** sends issued certificate to the **Server**.
9. **Server** requests from **Facade** token entry update with issued certificate.
10. **Facade** verifies token entry signature, updates token DB entry with issued certificate and signs it with **Facade private key**.
11. **Facade** sends signed updated token DB entry to **Server**.
12. **Server** stores token DB entry in database with its signature.
13. **Server** sends issued certificate and token ID to the **Token**.
14. **Token** stores issued certificate for company in local storage.
15. **Server** gracefully closes the connection with the **Token**.
16. **Token** reconnects to the **Server** using issued certificate.
17. **Server** gets token ID from subject of authenticated Websocket connection certificate subject and requests token DB entry from database.
18. **Database** returns token DB entry and connection with **Token** is successfully established.

#### Database entry

| Column | Value | Description |
|---|---|---|
| tokenID | uint64 | Random ID generated by Server |
| uid | string | Unique device identifier (This identifier does not identifies device, but installed application) |
| name | string | Token name |
| platform | string | Android, iOS, ~~Windows phone~~ |
| certificate | string | Certificate used for TLS connection |
| active | uint | Active status ( 0 / 1 ) |
| signature | string | Facade signature of the Token DB entry |

### Client TLS certificate initialization

#### Certificate issue flow

[![](https://mermaid.ink/img/pako:eNqNVdtu2zAM_RVBTxuWtE3i5mIMAboELQpse6jXDRjyIkt0otWWMklu5xX991G-NPacYAuQIBbJw8NDUn6mXAugIbXwMwfFYS3Z1rBsowh-WO60yrMYzEZVJ3tmnORyz5QjnDBLVqkE5fpG640RmEcf24tk3nqrHJgMhGSmIKurvpuIvduaORYzC3174s3XjDNxxMiEt15xJx-BrKUB7rQpKr_qlw-Xy3dMhHUNxAATlkhniX5SRMc_MIQkRmcnUJgYIsKQvwLUIU_S7cib6uHm_nZNmBK1LZLi7SE5Rt6AAsMcWHIXXZG9kY_4QB6gKINW0V2Lqg1J9uVjRL5BHGn-AKijVgpRpVYkt1Jt38fmfBnnMnVDqQgHVCORHBErFOtRkpDc-V5bDK9o41e6gnCs30OVIC36gx73pBHuGhzfIXfeqb8tmWgkK1E7uiV_6XbATtq61Ni5kkiaVGoiGDlfloTRw8qtAtE4rj_4gsqE6ON7oXPX1yIpOaCkUSe60qIlF2c9vVpYRFqbwyFV41I3_dA_5tvNjtTVAislKlEwHPtn85YuiFATXvUCu9293wvPrNvcilxfhFLsr2Dw-MCpjvG6Mpebuj5fUCN5XubAqVYn5GwcTsgqYvTEsYDjDt21QjWO0693qHazHs92upNogzuS4X1QeEH9auMdZ4q9p5ZqztIyim2hlblE1H6djm7aITVW-xme_msnyzERJ3rmxSg3qREjLuoJaNfSmQYR_3t8lcaoFBLcr4Sg56fc5SxNC3-r77wjrzr0yvcwfw2axZs3lXYHwt__dEAzvLCZFPi-ePZJNhSRMtjQEP8KZh42dKNe0M-_OKJCcRo6k8OAVuNQv1tomLDU4in25bvWnWcaPtNfNBzOpmcXl9PpZHwxnoxGwXwxoAUeTxZn4_k0WATj6SgYzRajlwH9XUKMziYX4_nldBbMZ5NZEASXL38AtABLqA?type=png)](https://mermaid.live/edit#pako:eNqNVdtu2zAM_RVBTxuWtE3i5mIMAboELQpse6jXDRjyIkt0otWWMklu5xX991G-NPacYAuQIBbJw8NDUn6mXAugIbXwMwfFYS3Z1rBsowh-WO60yrMYzEZVJ3tmnORyz5QjnDBLVqkE5fpG640RmEcf24tk3nqrHJgMhGSmIKurvpuIvduaORYzC3174s3XjDNxxMiEt15xJx-BrKUB7rQpKr_qlw-Xy3dMhHUNxAATlkhniX5SRMc_MIQkRmcnUJgYIsKQvwLUIU_S7cib6uHm_nZNmBK1LZLi7SE5Rt6AAsMcWHIXXZG9kY_4QB6gKINW0V2Lqg1J9uVjRL5BHGn-AKijVgpRpVYkt1Jt38fmfBnnMnVDqQgHVCORHBErFOtRkpDc-V5bDK9o41e6gnCs30OVIC36gx73pBHuGhzfIXfeqb8tmWgkK1E7uiV_6XbATtq61Ni5kkiaVGoiGDlfloTRw8qtAtE4rj_4gsqE6ON7oXPX1yIpOaCkUSe60qIlF2c9vVpYRFqbwyFV41I3_dA_5tvNjtTVAislKlEwHPtn85YuiFATXvUCu9293wvPrNvcilxfhFLsr2Dw-MCpjvG6Mpebuj5fUCN5XubAqVYn5GwcTsgqYvTEsYDjDt21QjWO0693qHazHs92upNogzuS4X1QeEH9auMdZ4q9p5ZqztIyim2hlblE1H6djm7aITVW-xme_msnyzERJ3rmxSg3qREjLuoJaNfSmQYR_3t8lcaoFBLcr4Sg56fc5SxNC3-r77wjrzr0yvcwfw2axZs3lXYHwt__dEAzvLCZFPi-ePZJNhSRMtjQEP8KZh42dKNe0M-_OKJCcRo6k8OAVuNQv1tomLDU4in25bvWnWcaPtNfNBzOpmcXl9PpZHwxnoxGwXwxoAUeTxZn4_k0WATj6SgYzRajlwH9XUKMziYX4_nldBbMZ5NZEASXL38AtABLqA)

1. **Client** fetches its object from **Active Directory**. Object contains computer information and also objectGUID and objectSid. Computers joined in domain has read access to its object with computer account. Combination of objectGUID and objectSid is unique for each computer and is used to identify computer connected to the **Server**.
2. **Active Directory** returns object to the **Client**.
3. **Client** generates RSA key pair for TLS connection and generates certificate signing request (CSR).
4. **Client** connects to **Server** using built-in client certificate issued by **CA** over mutually authenticated TLS (mTLS) Websocket connection and sends CSR with client information (name, uid, objectGUID, objectSid, ...) to the **Server**.
5. **Server** sends client information to **Facade** and requests client entry creation.
6. **Facade** fetches client object from **Active Directory** using objectGUID, objectSid and verifies that object exists and that matches the client information from the **Server**.
7. **Active directory** returns client object to the **Facade**.
8. **Facade** generates unique random client ID, creates client DB entry and signs it with **Facade private key**.
9. **Facade** sends signed client DB entry to **Server**.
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

#### Database entry

| Column | Value | Description |
|---|---|---|
| clientID | uint64 | Random ID generated by Server |
| uid | string | Unique identifier |
| name | string | Client name |
| type | string | Client type ( workstation / web / ... ) |
| data | string | Additional json encoded data ( domain, objectGUID, ... ) |
| certificate | string | Certificate used for TLS connection |
| active | uint | Active status ( 0 / 1 ) |
| signature | string | Facade signature of the Client DB entry |

## Policies and Factors

Policy is a set of rules specified for an action performed by Excalibur User which needs to be fulfilled to allow the action. Policy can specify which factors need to be provided by the user, allows the action to be performed just on some subset of clients, inside specified sets of geofences, and / or at the right time and day of a week.

Policies can contain any of the following rules and their combinations:

1.  Factors
    1.  Fingerprint
    2.  PIN
    3.  Face recognition
2.  Geofences - subset of geofences where user must be physically located to perform the action
3.  Clients - subset of clients on which the action is allowed to be performed
4.  Time of day
5.  Day of week
6.  IP address of the client
7.  IP address for the token
8.  Additional verification by manager / admin / support center

When registering, **Token** generates **privateKey, publicKey** pairs for each factor it supports using HW-backed secure enclave, **publicKey** is then signed by **Token** with **userCompanyPrivateKey** and sent to the **Server** to be stored for **Factor Verification**.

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
    <tr><td>userID</td><td>uint64</td><td>userID from userCompany certificate, verificator userID</td></tr>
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

1.  **Registration** - Users need to register first to perform any other action using Excalibur. During first registration, private-public pairs for factors are created and set for the **Token**.
2.  **Authentication** - Every Excalibur Authentication is intent-based, where the User intent is performed by scanning the dynamically changing (by default every 15 seconds, with 90 seconds validity) QR code from the display of the device where he wishes to login to. The QR code contains *companyID, clientID, authenticationToken* and *pairingToken* and by its dynamic nature provides a proximity feature - the user must be physically at the device to be able to scan it as it has limited time validity. After authentication factors are successfully verified - password is securely reconstructed at the **Client** and injected into the login process.
3.  **Authorization** - Every Excalibur Authorization is push notification based, for example, VPN-login where username needs to be entered will trigger a push notification to the **Token** of the User specified by the username. On the **Token**, the User is asked to confirm the given action with the exact specification of what is being confirmed and authentication factors are requested. RADIUS is the primary use case of Excalibur Authorization. In these cases, no password is reconstructed as no password is required.
4.  **Verification** - Verification is a special action where the User (Verificator) is confirming another User's’ (Initiator) identity directly from his mobile phone, either by scanning a QR code of the initiator phone or by receiving a push notification or using the Management Dashboard. Verification can be configured as a required action for every policy violation, it can be used for PIN reset, registration or login with policy violation. The Verificator confirms the action using his authentication factors and signs the action with his signature. Every policy change is also understood as verification of the change by an Admin.
5.  **Factors Reset** - Registered Users have an option to reset their authentication factors on their Tokens. Firstly, authentication factors are verified based on the security policy and if it succeeds, User proceeds to set new factors.

### Registration

#### Self Registration using password

1.  **User** begins self-registration by entering his credentials on any **Client** connected to the **Server. Client** verifies the credentials using system methods, on success sends the registration request containing the domain, username and password encrypted by **facadePublicKey** to the **Server**.
2.  **Server** forwards the received data to the **Facade**.
3.  **Facade** decrypts the password using its **facadePrivateKey**, verifies the credentials for the account against Active Directory, generates the **Account DB Entry**, **Registration DB Entry**, signs them with **facadePrivateKey** and sends them back to the **Server**.

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>Account DB Entry</th><th>Value</th><th>Description</th></tr>
    <tr><td>accountID</td><td>uint64</td><td>random id generated by Facade</td></tr>
    <tr><td>uid</td><td>string</td><td>unique identifier</td></tr>
    <tr><td>clientID</td><td>uint64</td><td>0 for AD account, clientID for local account</td></tr>
    <tr><td>type</td><td>string</td><td>account type ( active directory / local / ... )</td></tr>
    <tr><td>data</td><td>string</td><td>additional json encoded data ( username, domain, objectGUID, ... )</td></tr>
    <tr><td>username</td><td>string</td><td>username / domain\username / email / ...</td></tr>
    <tr><td>active</td><td>uint</td><td>active status ( 0 / 1 )</td></tr>
    <tr><td>signature</td><td>string</td><td>Facade Signature of the Account DB entry</td></tr>
    </table>

    <p></p>

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>Registration DB Entry</th><th>Value</th><th>Description</th></tr>
    <tr><td>registrationID</td><td>uint64</td><td>random id generated by Facade</td></tr>
    <tr><td>userID</td><td>string</td><td>0 for any user, userID for a specific user only</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>accountID</td></tr>
    <tr><td>creator</td><td>string</td><td>registration origin - client / dashboard / ...</td></tr>
    <tr><td>validUntil</td><td>uint64</td><td>validity timestamp - max 24h from creation</td></tr>
    <tr><td>active</td><td>uint</td><td>active status ( 0 / 1 )</td></tr>
    <tr><td>signature</td><td>string</td><td>Facade Signature of the Registration DB entry</td></tr>
    </table>

4.  **Server** verifies the signatures, stores the **Account DB entry** and **Registration DB entry** and generates **Registration QR Code** containing encrypted payload consisting of *companyID, registrationID* and server IP address which is then sent back to the **Client**.
5.  **Client** renders the **Registration QR code**.
6.  **User** using his **Token** scans the generated **Registration QR code**, decrypts it and proceeds with setting / verifying his factors (*face, fingerprint, pin, location*). After successful factor verification / setup -  registrationID is sent to the *Server*.
7.  **Server** retrieves stored **Registration DB Entry** using *registrationID*, verifies its signature and generates *registrationToken* = *{userID: userID, timestamp: currentTimestamp, accountID: accountID}*) which is signed with **serverPrivateKey** and sent back to the **Token** together with **serverPrivateKey** signed **Registration DB Entry**.
8.  **Token** generates private key and certificate signing requests (CSR) for **userCompany** and **userClient** certificates containing L=*companyID*, OU=*user*, CN=*userID*. Signed **Registration DB Entry** together with RegistrationToken, **userCompany** and **userClient** CSR`s are forwarded to the **CA**.
9.  **CA** verifies signatures of **Registration DB entry** proving that both **Server** and **Facade** signed it, verifies signature of the *registrationToken* with *serverPublicKey*, verifies that it matches data in **Registration DB entry** proving its authenticity, checks *timestamp*, verifies data in the CSR`s and on success issues **userCompany** and **userClient** certificates. Both certificates are then sent back to the **Token**.
10. **Token** stores **userCompany** and **userClient** certificates, creates **Registration Intent** and **UserAccount DB Entry** and signes them with **userCompanyPrivateKey**. The signed **Registration Intent**, **UserAccount DB Entry** together with **userCompanyPublic Certificate** are sent to **Server**.

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>Registration Intent</th><th>Value</th><th>Description</th></tr>
    <tr><td>tokenID</td><td>uint64</td><td>tokenID generated by the Server</td></tr>
    <tr><td>userID</td><td>uint64</td><td>userID from userCompany certificate</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>accountID of the registered account</td></tr>
    <tr><td>action</td><td>string</td><td>“registration”</td></tr>
    <tr><td>actionToken</td><td>uint64</td><td>registrationID</td></tr>
    <tr><td>targetID</td><td>uint64</td><td>registrationID</td></tr>
    <tr><td>targetSignature</td><td>string</td><td>userCompany Signature of the Registration DB entry</td></tr>
    <tr><td>timestamp</td><td>uint64</td><td>current timestamp</td></tr>
    <tr><td>signature</td><td>string</td><td>userCompany Signature of the registration intent</td></tr>
    </table>

    <p></p>

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>UserAccount DB Entry</th><th>Value</th><th>Description</th></tr>
    <tr><td>userID</td><td>uint64</td><td>userID from certificate</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>accountID from registration</td></tr>
    <tr><td>active</td><td>uint</td><td>active status ( 0 / 1 )</td></tr>
    <tr><td>signature</td><td>string</td><td>UserCompany Signature of the UserAccount DB entry</td></tr>
    </table>

11. **Server** verifies that the **userCompanyPublic** certificate was issued by the **CA**, on success uses it to verify the signature of **User Account DB entry**, verifies that information in the issued certificate match Registration / User Account DB entries then forwards **userCompanyPublic Certificate** and **UserAccount DB Entry** to the Facade.
12. **Facade** verifies that the **userCompanyPublic** certificate was issued by the **CA**, on success uses it to verify the signature of **User Account DB**, verifies that information in the issued certificate match Registration / **User Account DB** entries, signs the signature of **User Account DB** entry with its **facadePrivateKey** and sends the updated signature back to the **Server**.
13. **Server** may perform additional signing of the **UserAccount DB Entry** based on security policies (for example additional verification by Administrator, Manager or Service Desk operator may follow with each party further signing the signature with its **userCompanyPrivateKey**). Then, it stores the updated **UserAccount DB Entry** to the DB and informs the **Token** about successful registration.

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>UserAccount DB Entry</th><th>Value</th><th>Description</th></tr>
    <tr><td>userID</td><td>uint64</td><td>userID from certificate</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>accountID from registration</td></tr>
    <tr><td>active</td><td>uint</td><td>active status ( 0 / 1 )</td></tr>
    <tr><td>signature</td><td>string</td><td>Facade Signature of UserCompany Signature of the UserAccount DB entry</td></tr>
    </table>

#### Registration by Admin, Manager or Service Desk Operator

<ol style="color:#0070c0;padding-left:25px" >
    <li><b>Administrator, Manager</b> or <b>Service Desk Operator</b> (<i>initiator</i>) begins registration by selecting the user via Excalibur Dashboard. <b>Server</b> verifies the permissions of the <i>initiator</i> to perform the registration and then sends the registration request containing the <i>domain</i>, <i>username</i> and <i>initiator’s UserAccount</i> entry signed by <b>serverPrivateKey</b> to the <b>Facade</b>.</li>
    <li><b>Facade</b> verifies signature of the <i>initiator’s UserAccount</i> entry after that verifies permissions to perform the registration for the user. On success generates the <b>Account DB Entry, Registration DB Entry</b> with creator equal to <i>initiator</i> (see step 3 of <u>Self Registration using password</u>) and sends them back to the <b>Server</b>.</li>
    <li><b>Server</b> verifies the signatures and stores the Account DB entry and <b>Registration DB entry</b>, generates <b>Registration QR Code</b> containing encrypted payload consisting of <i>companyID</i>, <i>registrationID</i> and <i>server IP address</i> which is then sent to user’s email address or rendered in Excalibur Dashboard / on <i>Initiator’s token</i>.</li>
    <li><b>User</b> using his Token scans the <b>Registration QR Code</b> and continues in step 6 of <b><u>Self Registration using password</u></b>.</li>
</ol>
<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image2.png">
      <img alt="!Description" src="images/image2.png" />
    </a>
     </div>
</p>

### Authentication

1.  Each **Client** generates a new **Authentication QR** containing *companyID, clientID, authenticationToken* and *pairingToken* by default every 15 seconds, with 90 seconds validity. *AuthenticationToken* and *pairingToken* are random 64-bit unsigned integers.
2.  **User** begins the authentication procedure by scanning the generated **Authentication QR** with his registered **Token**. **Token** then sends an authentication request containing clientID to the **Server**.
3.  **Server** then retrieves each linked account that can be used to perform authentication at the Client (clientID) for the user from DB and sends them back to the **Token**.
4.  **User** then selects which account (accountID) will be used for the authentication procedure (if there is only one account it is automatically selected) and replies to the **Server** with **userClientPrivateKey** signed authentication intent for selected account and token cryptopart T encrypted with **facadePublicKey**. 
5.  **Server** verifies the authentication intent, performs **factors verification** against matching authentication policy and if successful, sends server cryptopart S fetched from DB, token cryptopart T encrypted with **facadePublicKey**, the client DB entry and the authentication intent to the **Facade**.
6.  **Facade** verifies the authentication intent - signature, and data, on success verifies the signature of the client DB entry, on success decrypts token cryptopart T using **facadePrivateKey**, performs XOR operation on cryptoparts S and T to get P (P = S ⊕ T), verifies against Active Directory that P for the given user is correct, on success generates random passphrase R, and sends AESencrypt(R, P) together with R encrypted using **clientPublicKey** fetched from client DB entry to the **Server**.

    <table class="center">
    <col width="20%">
    <col width="10%">
    <col width="70%">
    <tr><th>Authentication Intent</th><th>Value</th><th>Description</th></tr>
    <tr><td>tokenID</td><td>uint64</td><td>tokenID generated by the Server</td></tr>
    <tr><td>userID</td><td>uint64</td><td>userID from userCompany certificate</td></tr>
    <tr><td>accountID</td><td>uint64</td><td>selected accountID</td></tr>
    <tr><td>action</td><td>string</td><td>“authentication”</td></tr>
    <tr><td>actionToken</td><td>uint64</td><td>authenticationToken</td></tr>
    <tr><td>targetID</td><td>uint64</td><td>clientID</td></tr>
    <tr><td>targetSignature</td><td>string</td><td>userCompany Signature of the Client DB entry</td></tr>
    <tr><td>timestamp</td><td>uint64</td><td>current timestamp</td></tr>
    <tr><td>signature</td><td>string</td><td>userCompany Signature of the authentication intent</td></tr>
    </table>

7.  **Server** forwards *AESencrypt(R, P)*, Authentication Intent and R encrypted with **clientPublicKey** to the **Client**.
8.  **Client** checks if it has got the **userClientPublicKey** and **userCompanyPublicKey** stored in its secure storage. If not, it proceeds with the <b style="color:#0070c0">Pairing procedure</b>:

<p>
    <ol style="color:#0070c0;padding-left:25px" >
        <li value="81"><b>Client</b> sends pairing request containing <i>authenticationToken</i> and <i>tokenID</i> to the <b>Server</b>.</li>
        <li value="82"><b>Server</b> forwards the pairing request to the <b>Token</b> (<i>tokenID</i>).</li>
        <li value="83"><b>Token</b> retrieves the pairingToken corresponding to the <i>authenticationToken</i> and sends <b>AES Encrypted userCompanyPublicKey</b> and <b>userClientPublicKey</b> with <i>phairingToken</i> as passphrase back to the <b>Server</b>.</li>
        <li value="84">As pairingToken is only known to the <b>Token</b> and the <b>Client</b>, <b>Server</b> is unable to decrypt the certificates, it just forwards them <b>AES Encrypted</b> to the <b>Client</b>.</li>
        <li value="85"><b>Client</b> then uses corresponding <i>pairingToken</i> as passphrase <b>AESDecrypts</b> the <b>userCompanyPublicKey</b> and <b>userClientPublicKey</b>, and securely stores them.</li>
    </ol> 
</p>

Using the **userCompanyPublicKey Client** verifies the authentication intent, then verifies the **Account DB Entry** and using the **clientPrivateKey** decrypts passphrase R, AES Decrypts using R and gets password P. P is then used to log into the account.
<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image9.png">
      <img alt="!Description" src="images/image9.png" />
    </a>
     </div>
</p>

#### Getting/Setting Credentials

1.  If the password is not correct, it’s expired or there were no cryptoparts S, T present in the **Authentication** request, **Client** proceeds by asking the **User** for the current password for the account (and new one in case of expired password). **Client** then verifies the current password submitted by the **User** (and sets the new password if it was expired). Domain, username and password encrypted by **facadePublicKey** are then sent to the **Server** and **User** is being logged in.
2.  **Server** forwards the received data to the **Facade**.
3.  **Facade** decrypts the password using its **facadePrivateKey**, verifies the credentials for the account against Active Directory and generates random S which is then XORed with the password P so we get T (P = S ⊕ T). **Facade** then encrypts the token cryptopart T with **userCompanyPublicKey** and sends it together with S to the **Server**.
4.  **Server** then stores cryptopart S for the account in **DB** and forwards encrypted token cryptopart T to the Token.
5.  **Token** then decrypts encrypted T using its **userCompanyPrivateKey** and stores it securely.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image4.png">
      <img alt="!Description" src="images/image4.png" />
    </a>
     </div>
</p>

#### Dynamic Passwords

When Dynamic passwords are enabled, the user passwords are changed automatically after the last active session is terminated, effectively creating a system using random One-Time Passwords (OTPs). While there are parallel sessions of a single user on different devices, the password for that user cannot be changed to avoid SSO-related complications.

1.  On each session, termination **Client** notifies the **Server** and if there are no more active sessions for **User’s** account, **Server** verifies **User’s** access to the account - verifying the signature of **UserAccount DB Entry,** and forwards it to the Facade.
2.  Facade again verifies the **UserAccount DB Entry** and generates new random password P for the account. Password P is then XORed with a randomly generated S so we get T (T = S ⊕ P). Password for the account is then changed by the Facade to P, token cryptopart T encrypted with **userCompanyPublicKey** and server cryptopart S are then sent to the **Server**.
3.  **Server** stores cryptopart S into **DB**, and if possible send encrypted token cryptopart T to the **Token** - otherwise, it is cached in the **DB** until **Token** reconnects.
4.  **Token** receives the encrypted cryptopart T, decrypts it with its **userCompanyPrivateKey** and stores it securely in its Secure Storage.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" />
    </a>
     </div>
</p>

### Authorization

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

<ol style="color:#0070c0"><li><b>Authorization</b> starts by any supported component (for example RADIUS integration component) requesting access on behalf of <b>User’s</b> account. <b>Server</b> receives the authorization request, generates <i>authorizationToken<i>, associates it with received account and component info, and proceeds with the regular step 2.</li></ol>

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

1.  **User** begins the factor reset procedure by clicking “Factor reset” button in his registered **Token**. **Token** then generates Factor Reset Intent and sends it together  with factorType to the **Server**.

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

[Excalibur Tresk Whitepaper](../../whitepapers/excalibur-tresk-whitepaper/README.md)

[Excalibur FAQ](../../faq/excalibur-faq/README.md)