# Excalibur MFA/PAM - Deployment documentation

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Introduction

Excalibur utilizes the mobile phone to act as a secure hardware token for any and all authentication and authorization needs inside of the enterprise. The ultimate goal is to move all forms of authentication and authorization away from passwords, replacing them seamlessly with smartphone-based strong but user friendly multi-factor authentication. Excalibur’s unique value is in providing backward compatibility with all the applications, Operating System (OS) and services the enterprise uses today creating a bridge between the password-based present day and password-free future.

Excalibur is not limited to OS login. Excalibur Privileged Access Management (PAM) and SAM provide web-based access to Enterprise resources – acting as a HTML5 to other protocols proxy server (Remote Desktop Protocol (RDP), SSH, Telnet, Virtual Network Computing (VNC) or even Browser access).

One of the core innovations of Excalibur is its ability to defeat all attacks on credentials as Excalibur is able to automatically change password on each login. In the Excalibur user flow – the password is no longer entered by the user – the user never even knows the password, it is just a random string used in the background, seamlessly injected into the login process by Excalibur. The user instead just interacts with the mobile phone – using it to provide various authentication factors as required by the defined security policy.

In Excalibur PAM - zero-trust means the client machine doesn’t need to be trusted as nothing is installed on it and all access from it goes via browser. The client machine doesn’t get access to the internal network so viruses, malware, ransomware etc. cannot spread.

As Excalibur is passwordless the user authentication is zero-trust too, the user has no way to delegate the access granted to him as access is tied to his smartphone (ownership factor), location factor (such as his branch office), knowledge factor (his Personal Identification Number (PIN) code) and ideally some form of biometry (HW on device biometric sensor and/or front facing camera facial recognition).

Excalibur PAM considers all sessions “privileged” and by default recorded. That’s why we also tend to call it SAM - Streamed Access Management. Every action taken by the user is cryptographically signed to certify it was performed by the authenticated user. The effect of this is that there is continuous matching of every user action (as every user action and user PAM session is recorded and cryptographically signed) to strongly multi-factor authenticated identity. With no way to delegate access or claim it was some other user. Excalibur is by itself zero-trust, all credentials are cryptographically distributed across the server and the user phone so that they can not leak from the Excalibur server – protecting data at rest. Every action performed by Excalibur is verified on all elements participating in its execution meaning that even if the Excalibur server would be compromised the attacker would not be able to leak any useful information nor impersonate any other user. 

Even despite all precautions – Excalibur PAM can function without the need to store any credentials in it – in that case it just creates a proxy and the authentication itself will be performed in the PAM session. For example – imagine an RDP session with Network Level Authentication (NLA) disabled – Excalibur PAM creates just an RDP to HTML5 proxy – the Windows login screen will be displayed. Excalibur has industry unique Windows integration – making it completely password-less to login to any Windows machine / resource – if our windows component is installed on the destination server the user will just see a QR code to login exactly as everywhere else in Excalibur. This way the Excalibur PAM can be completely password-free / have no stored credentials – effectively creating a zero-trust PAM.

Rather than separating PAM/SAM and authentication, in Excalibur PAM/SAM and authentication is understood as strongly coupled, related, security measures, which best work together. Excalibur is conceptually designed to operate using the whitelisting principle. This means that everything that is not explicitly allowed is denied. Hiding assets behind Excalibur allows combining PAM/SAM and authentication into one element. Assets do not need to be exposed anymore, so attacking them directly is no longer possible.

Excalibur's preferred deployment model is hybrid-cloud in which server and database are located in a cloud that is run by Excalibur or a partner of Excalibur, other components such as Active Directory (AD) Facade, OS clients etc are located in the customer network. To allow for PAM/SAM to work in a hybrid cloud environment - automated tunneling utilizing the SSH protocol is used (TRESK).

There are several use cases for Excalibur:

​1. Windows Multi Factor Authentication (MFA) login;

​2. Integration with existing infrastructure / 3rd party applications via standard protocols and technologies (such as AD, Fast IDentity Online (FIDO), Lightweight Directory Access Protocol (LDAP), Single Sign On (SSO), Security Assertion Markup Language (SAML) etc.);

​3. PAM/SAM for remote access to standard protocols (such as HTTP/HTTPS, RDP, SSH, VNC, Telnet, Kubernetes etc.

The aim of this document is to help understand the available deployment options and associated considerations.

## Architecture overview 

### Main components

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image9.png">
      <img alt="!Description" src="images/image9.png" />
    </a>
  </div>
</p>-

#### Excalibur Server

Provides a persistent network and storage central point, and therefore must be accessible from all components. It also provides a web-based management interface - the Dashboard, as well as API (WebSDK, SAML, …), which takes care of communication and operations with integration components. Excalibur PAM is part of Excalibur Dashboard running on the Excalibur server. More details in [Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual)

##### Deployment considerations

-   hybrid-cloud
    -   no extra infrastructure needed for Excalibur Server on customer's side
-   on-premise
    -   single or multi-node
        -   8 CPU cores
        -   8 GB of RAM
        -   100 GB of disk for OS / application / internal DB use.
    -   The preferred Excalibur Server Operating System is the latest Ubuntu Server LTS at the time of deployment. Other Linux distributions can also be used with prior notice before deployment for compatibility testing.
    -   Excalibur Server is shipped as Docker Swarm stack so the latest Docker Engine should be installed on the host machine.
    -   PAM
        -   at least 200GB of disk capacity (capacity sufficient for pilot including the PAM session recordings)

#### Excalibur Token

The Excalibur mobile application utilizes the user’s mobile phone as a hardware security token - therefore in Excalibur, we call the mobile phone the token. It is primarily used to interact with the user - input of authentication factors, viewing of sessions and their history as well as providing remote locking / logout of sessions. Excalibur Token uses the biometric sensors if available and HW secure element if supported by the phone. More details in [Excalibur User Manual](../../getting-started/excalibur-user-manual).

##### Deployment considerations

-   Mobile app can be distributed via platform specific app stores (PlayStore, AppleStore) or via corporate MDA.
-   Android 6 and newer are preferred due to native fingerprint support.
-   iOS 10 and newer.
-   Hardware biometric sensor is strongly preferred on all devices.

#### Excalibur Client

In the context of Excalibur, the client is usually a PC with installed specialized software (Excalibur Client). The client component provides the Excalibur login screen that is displayed on top of the default Operating System login screen / lock screen. This is achieved utilizing the Excalibur Credential Provider (CP). More details in [Excalibur Client](../../setup/excalibur-client-installation-manual) documentation.

##### Deployment considerations

-   Windows is the preferred Client OS.
-   any Windows 7 / Windows 2008R2 and newer
-   both 32 and 64 bit OS versions are supported.
-   For zero-trust Excalibur PAM – Excalibur client must be installed on the Windows server where RemoteApps will be executing – **this way Excalibur PAM does not need to ever handle any credentials**.

#### Excalibur Facade

Component that interacts with the Active Directory (AD) and thus must be installed on at least one domain-joined server, preferably on a Domain Controller (AD DS role). It runs as a system service and interacts with the AD utilizing the Remote Protocol Directory Replication Service (DRS) or LDAP as a backup option. Facade also performs cryptographic operations for most of Excalibur actions. More details in [Excalibur AD Facade Manual](../../setup/excalibur-ad-facade-manual).

##### Deployment considerations

-   OS: Microsoft Windows Server 2008 R2 or newer
-   64bit only
-   gMSA or ADDC
-   Facade must be installed on an Active Directory Server in the domain where the pilot users are and pilot machines are domain-joined.
-   Facade does perform cryptographic operations for which the server should have sufficient CPU capacity to accommodate.

#### Database

Built-in single/multi-node high availability MariaDB database. If requested any of the following database engines can be used as external storage for backup snapshots:

-   Oracle SQL
-   MySQL / MariaDB

##### Deployment considerations

-   on-premise - appropriate HW resources are needed
-   hybrid-cloud - by default completely created and maintained by Excalibur

#### Excalibur CA

Excalibur Certificate Authority (CA) issues certificates to other Excalibur components. For security reasons, Excalibur provides a cloud-based CA - so that even if the customer is fully compromised the attacker will not gain control over provisioning of new user tokens or impersonating existing tokens. More details in [Excalibur Whitepaper](../../whitepapers/excalibur-whitepaper) documentation.

##### Deployment considerations

-   Excalibur CA is fully maintained by Excalibur in a cloud environment so the only requirement is direct network connection with Excalibur Tokens.

### Deployment types

#### On-premise deployment

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image4.png">
      <img alt="!Description" src="images/image4.png" />
    </a>
  </div>
</p>

##### Deployment considerations

-   Components are located in customer’s network
-   Only CA is in cloud
-   Customer is responsible for maintaining / operation of all components in their network
-   Support is complex, remote access is necessary
-   Software updates are delayed as they have to go thru several DEV/INT/PROD environments

#### Hybrid-cloud deployment

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image10.png">
      <img alt="!Description" src="images/image10.png" />
    </a>
  </div>
</p>

Deployment considerations

-   Excalibur/Partner managed service
-   Minimal deployment complexity for customer
-   Software updates are immediate
-   Support is immediate, remote access into customer infrastructure is not necessary
-   TRESK component is necessary for PAM/SAM access to resources inside of customer network

### Network communication 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image7.png">
      <img alt="!Description" src="images/image7.png" />
    </a>
  </div>
</p>

#### Incoming connections

**Application server port** - connections on this port handles core communication by main components thus must be reachable by all clients and tokens (ideally reachable from the public Internet). Connection properties are:

-   port - 6632
-   type - TCP
-   protocol - HTTP upgraded to Websocket
-   security - mutually authenticated TLS

**Facade port** - connections on this port are used only by Facade components to exchange messages with Excalibur Server thus must be reachable only from the Active Directory Server or domain joined controller on which Facade component is installed (strictly reachable from internal network). Connections properties are:

-   port - 65321
-   type - TCP
-   protocol - HTTP upgraded to Websocket
-   security - mutually authenticated TLS

**Dashboard/API port** - resources accessible on this port are used by end users (employee - PAM, administrator - Dashboard administration) or external systems (API, SAML SP, …) thus must be reachable from networks where accessing entities are situated. Connections properties are:

-   port - 443
-   type - TCP
-   protocol - HTTP
-   security - TLS v3

**TRESK-Server port** - connections on this port are only used by TRESK-VM or TRESK-Client to establish a secured forwarding tunnel thus must be reachable from networks where those components are situated. Connections properties are:

-   port - 43022
-   type - TCP
-   protocol - SSH
-   security - PKI

#### Outgoing connections

**Excalibur connects to push notification servers** to send push notifications to registered Tokens. Firewall must be configured to allow this Excalibur Server outgoing communication.

-   Firebase cloud messaging (Android) - all IP ranges from AS15169, destination ports 5228, 5229, 5230 (TCP)^[[1]](#references)^
-   Apple Push (iPhone) - 17.0.0.0/8, destination ports 443, 2195, 2196, 2197, 5223 (TCP)^[[2]](#references)^

**Database** - in case that external database is used over build-in instance or external database is used as a backup storage, then appropriate port must be allowed on the firewall.

#### Cluster connections

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image2.png">
      <img alt="!Description" src="images/image2.png" />
    </a>
  </div>
</p>

**Swarm overlay network** - distributed network among multiple Docker daemon hosts (in case of multi-node deployment). This network sits on top of (overlays) the host-specific networks, allowing containers connected to it (including swarm service containers) to communicate securely when encryption is enabled. Docker transparently handles routing of each packet to and from the correct Docker daemon host and the correct destination container.

You need the following ports open to traffic to and from each Docker host participating on an overlay network:

-   TCP port 2377 for cluster management communications
-   TCP and UDP port 7946 for communication among nodes
-   UDP port 4789 for overlay network traffic

When you enable overlay encryption, Docker creates IPSEC tunnels between all the nodes where tasks are scheduled for services attached to the overlay network. These tunnels also use the AES algorithm in GCM mode and manager nodes automatically rotate the keys every 12 hours.

### High availability

The architecture of Excalibur Server is fully based on Docker which includes swarm mode for natively managing a cluster of Docker Engines called a **swarm**^[[3]](#references)^. A swarm consists of multiple Docker hosts which run in swarm mode and act as managers and workers. If any node becomes unavailable, Docker schedules that node’s tasks on other nodes. The swarm manager uses ingress load balancing to expose the services you want to make available externally to the swarm. Each node in the swarm enforces TLS mutual authentication and encryption to secure communications between itself and all other nodes. One of the key advantages of swarm services is that you can modify a service’s configuration, including the networks and volumes it is connected to, without the need to manually restart the service. Docker will update the configuration, stop the service tasks with the out of date configuration, and create new ones matching the desired configuration. This technology is used for Excalibur to ensure high availability of service across multiple data centers.

#### Excalibur Server

High availability of Excalibur Server consists of two (or more) master swarm nodes. Nodes are situated in different data centers interconnected with an overlay network and they are operating in ACTIVE-PASSIVE mode. Services on both active and passive nodes are fully operational all the time to ensure the shortest possible transition time after a failure of an active node.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image1.png">
      <img alt="!Description" src="images/image1.png" />
    </a>
    <a href="images/image12.png">
      <img alt="!Description" src="images/image12.png" />
    </a>
  </div>
</p>

##### Automatic failover 

In case an active node fails or is unavailable, the DNS load balancer is automatically forwarding all inbound network communication to endpoints on secondary node (Data Center \#2). All client and token connections are seamlessly moved to the secondary node by using an internal reconnect mechanism.

##### Transparent Recovery 

The automatic failover process ensures high availability of service endpoints, however some client and token operations are not fully stateless and could be aborted during the recovery process.

##### Deployment considerations

A docker cluster offers multiple rollout/rollback strategies, for example

-   services on multiple nodes can be updated at once
-   services can be updated sequentially by following internal upgrade process

#### Database 

Database layer of Excalibur Server is based on MariaDB Platform, which supports multi-master clustering via MariaDB Cluster (i.e., Galera Cluster). The originating node assigns a transaction a GTID, and during the commit phase, sends all of the rows modified by it (i.e., writes) to every node within the cluster, including itself. If the writes are accepted by every node within the cluster, the originating node applies the writes and commits the transaction. The other nodes will apply the writes and commit the transaction asynchronously.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" />
    </a>
  </div>
</p>

##### Automatic failover

If there is a node failure, the cluster will automatically remove it and the database proxy, MariaDB MaxScale, will stop routing queries to it. If the database proxy was routing reads and writes to the failed node, and because every node can accept reads and writes, the database proxy will select a different node and begin routing reads and writes to it.

##### Transparent Recovery

The automatic failover process ensures the database is always available, but it is not transparent to applications because they have to create new connections and retry queries/transactions if the master fails. However, the database proxy includes advanced options to prevent applications from being interrupted by a failed database server with or without automatic failover.

##### Deployment considerations

A cluster can be deployed across multiple data centers if

-   there is enough network bandwidth between them to minimize latency and
-   the write sets are small (i.e., transactions to not change a lot of rows).


## Features

### OS Login

Most basic feature of Excalibur is login into the Operating System. Login (authentication) is performed by scanning the dynamically changing (by default every 15 seconds, with 90 seconds validity) QR code from the display of the device where Excalibur Client was installed. The login QR code contains all necessary parameters to perform action and by its dynamic nature provides a proximity feature - the user must be physically at the device to be able to scan it as it has limited time validity. During authentication all security factors defined by security policy are verified and after successful verification password is securely reconstructed at the place and injected into the login process.

With Excalibur Client user can perform three types of authentications [Excalibur User Manual](../../getting-started/excalibur-user-manual):

-   **online login** - Excalibur Token and Excalibur Client participating on authentication must have active (and stable) connectivity to the server. 
-   **offline login** - one or both interacting components have problem with connectivity and Excalibur will allow you to log in using offline One-Time Password (OTP).
-   **token-less login** - fallback option/feature of Excalibur Client in cases when phone is missing or non functional.

Deployment considerations

-   Currently only Windows implementation of Excalibur Client is available.
-   First offline login is possible to realize only after the first successful online login.
-   OTP has a limited validity and is valid only for one offline login to the computer.
-   The ability to login without a mobile phone with Excalibur may be prohibited by the administrator under the company security policies.

### TRESK

In the Excalibur context TRESK (Tunnel Resolver Component) allows access to any Target inside the Intranet with almost zero infrastructure or policy (re)configuration! More details in [Excalibur Tresk Whitepaper](../../whitepapers/excalibur-tresk-whitepaper) documentation.

TRESK consisting of several components:

-   cloud infrastructure
    -   TRESK-Server
-   customer\`s infrastructure
    -   TRESK-VM
    -   TRESK-Client

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image11.png">
      <img alt="!Description" src="images/image11.png" />
    </a>
  </div>
</p>

#### TRESK-Server

TRESK-Server provides an endpoint which serves TRESK-VM or TRESK-Client SSH tunnel initialization and handles actions needed for successful SSH tunnel establishment, such as creating temporary users with appropriate public/private key pair authentication etc.

##### Deployment considerations

-   TRESK-Server is integrated into Excalibur Server since version 3.3.5.

#### TRESK-VM

The purpose of TRESK-VM is to provide access to the Targets from the TRESK-Server side, since the Targets are usually inaccessible from the Cloud environment. It is implemented as a Docker container, deployed in the customer's internal network (Intranet). TRESK-VM provides an encrypted connection between the target service or computer (target) in the Intranet and the TRESK-Server component on the Excalibur Cloud side, via the so-called SSH port forwarding (or SSH tunneling).

##### Deployment considerations

-   Operating system: Any OS capable of running Docker
-   TRESK-VM must be able to connect to the TRESK Server
-   Targets must be accessible by TRESK-VM host

#### TRESK-Client

TRESK-Client component is realized as a script (Bash on Linux or PowerShell on Windows) installed directly on Target, with no further dependencies needed from the OS. TRESK-Client initializes SSH tunnel to TRESK-Server. After successful SSH tunnel initialization Target’s services are available from TRESK-Server through TRESK-Client via specific ports.

##### Deployment considerations

-   Operating system: Windows 7 or later, Linux 
-   TRESK-Client must be able to connect to the TRESK-Server (Excalibur Server)
-   Running TRESK-Client script does not require any special OS permissions nor any further OS dependencies
-   The use of TRESK-Client is dedicated to extreme cases when connection to TRESK-Server is not possible thru TRESK-VM established tunnel.

### SAML

Security Assertion Markup Language (SAML) is an open standard for exchanging authentication and authorization data between parties, in particular, between an identity provider and a service provider. SAML is an XML-based markup language for security assertions (statements that service providers use to make access-control decisions) .

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image3.png">
      <img alt="!Description" src="images/image3.png" />
    </a>
  </div>
</p>

Excalibur Server acts as identity provider (IDP), so authentication can be unified across all service providers (SP) providing a secure and seamless Excalibur authentication experience. Service Providers are services like Office365, Cisco ASA, Gmail etc to which Excalibur provides users. Those providers are configured metadata stored on Excalibur Server. Administrators can add/edit/remove SPs properties through the SAML dashboard section ([Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual)).

Flow which user experience during authentication by using Excalibur SAML as authentication authority is almost identical to the process of login into the operating system by using Excalibur Client logon screen ([Excalibur User Manual](../../getting-started/excalibur-user-manual)). During authentication process two system calls to Excalibur Server API are made:

-   SAML post - SAML authentication request from SP is sent from user’s browser to the IDP by using html form.
-   SAML redirect - redirection is returned upon authentication call to SP. Authentication request is part of URL parameters.

More advanced description of Excalibur SAML IDP is in the [Excalibur SAML Integration](../../integrations/excalibur-saml-integration-manual) documentation. 

##### Deployment considerations

<!--- -   User management is -->

### PAM

Excalibur PAM (Privileged Access Management) is able to provide controlled access to most services / servers / applications by supporting a wide range of protocols. All these applications can be accessed by any web browser supporting HTML5, even mobile web browsers are supported.

Access to PAM protected resources is granted only on a whitelitest basis. Clients can not access the protected resource directly, only via Excalibur PAM after being strongly multi-factor authenticated into Excalibur Dashboard. More details in [Excalibur PAM Manual](../../getting-started/excalibur-pam-manual).

Protocols currently supported by Excalibur heavily customized Apache Guacamole^[[4]](#references)^:

-   Standard
    -   SSH
    -   VNC
    -   RDP
-   Web resources:
    -   Virtual Browser
    -   HTTP-Proxy

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image8.png">
      <img alt="!Description" src="images/image8.png" />
    </a>
  </div>
</p>

##### Deployment considerations

-   Virtual Browser and HTTP-Proxy are both capable of authenticating user via the SAML protocol.
-   Access to Excalibur can be further restricted by requiring a VPN that would configure the default gateway in a way that would route all traffic thru the VPN to the effect that only Excalibur would be accessible from the PC when the VPN would be connected - thus the PC would not have Internet connectivity when connected to the VPN - effectively defeating a wide range of potential attacks where the PC could be compromised and remotely controlled by an malicious third party.
-   All access to PAM resources is recorded.
-   SAML authentication is integrated directly into the HTTP-Proxy / Virtual Browser.

#### Virtual Browser

Virtual Browser (VB) is Excalibur’s implementation of Remote Browser Isolation (RBI). It works by streaming vector images from a server-based instance of Chromium while allowing full remote control of this browser instance by the user directly from his web browser. This is beneficial mainly for security reasons, since the client's browser **does not have access** to the original HTML page, nor Javascript or cookies etc. DOM is executed in the Virtual Browser, so a web page is completely isolated from the client's browser, thus the name -- **Virtual Browser**. In contrast to video codecs - Virtual browser works with vector graphics and only the modified parts of the image are transfered. This means that the image / text quality presented to the end user is always lossless, no matter the resolution, frame-rate or other factors. As with all Excalibur PAM components - Virtual Browser records all sessions (server-side recording). User input is indexed and saved, so it can be used for pattern matching, or other analytics purposes.

##### Deployment considerations

-   Attacker can not attack the protected web resource as all access to it is just “streamed” to the user, also the user is protected from any malicious activity from the web resource as DOM is isolated on the server.
-   Server-side recording.
-   USB token authentication solutions can’t be used, because DOM is completely isolated - aka not running on the computer where the USB token is plugged in.

#### HTTP-Proxy

HTTP-Proxy is a light-weight alternative to Virtual Browser. It serves a similar purpose as Virtual Browser, but **does not share the same security advantages** such as complete DOM isolation, yet it has its own benefits - mostly compatibility wise. It terminates HTTP(S) connection from the client and creates a new one to the server, effectively acting as a Man-in-the-Middle. Main difference between HTTP-Proxy and Virtual Browser is where HTML DOM is executed / interpreted. Virtual Browser executes all code on the server side, which has its security benefits and compatibility limitations. On the other hand HTTP-Proxy just proxies traffic, so the **code is executed in the client’s browser**.

##### Deployment considerations

-   Client-side recording.
-   DOM is executed directly on the client.
-   HTTP / HTTPS is proxied via Excalibur.
-   Excalibur smartphone based multi-factor authentication (MFA) can be combined with other authentication mechanisms such as USB authentication tokens.
-   Benefit of `HTTP-Proxy` approach over `Virtual Browser` is that existing PKI-based authentication mechanisms continue to function while providing the same “business value” - recording of all user activity, no direct connectivity, connectivity only after being strongly multi-factor authenticated.


## References

[Excalibur Whitepaper](../../whitepapers/excalibur-whitepaper)

[Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual)

[Excalibur User Manual](../../getting-started/excalibur-user-manual)

[Excalibur Client Installation manual](../../setup/excalibur-client-installation-manual)

[Excalibur AD Facade Manual](../../setup/excalibur-ad-facade-manual)

[Excalibur Tresk Whitepaper](../../whitepapers/excalibur-tresk-whitepaper)

[Excalibur SAML Integration](../../integrations/excalibur-saml-integration-manual) 

[Excalibur PAM Manual](../../getting-started/excalibur-pam-manual)


* * * * *

[[1]](#ftnt_ref1) [https://firebase.google.com/docs/cloud-messaging/concept-options](https://firebase.google.com/docs/cloud-messaging/concept-options)

[[2]](#ftnt_ref2) [https://support.apple.com/en-gb/HT203609](https://support.apple.com/en-gb/HT203609)

[[3]](#ftnt_ref3) [https://docs.docker.com/engine/swarm/]https://docs.docker.com/engine/swarm/)

[[4]](#ftnt_ref4) [https://guacamole.apache.org/](https://guacamole.apache.org/)

