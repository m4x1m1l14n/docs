# PAM manual

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Introduction 

Excalibur utilizes the mobile phone to act as a secure hardware token for any and all authentication and authorization inside of the Enterprise. Excalibur PAM (Privileged Access Management) provides web-based zero-trust access to Enterprise resources. Zero-trust means the client machine doesn’t need to be trusted as nothing is installed on it and all access from it goes via browser or native client utilizing a well-known protocol such as RDP. The client machine doesn’t get access to the internal network.

This manual describes how to use Excalibur PAM as well as PAM Management for users with admin privileges.

## Prerequisites

To be able to use Excalibur PAM it is necessary to have:

1.  Registered account in Excalibur
2.  Modern web browser (Chrome is strongly preferred).
3.  Excalibur application on your smartphone, download from: [https://getexcalibur.com](https://getexcalibur.com/) (in the footer)
4.  Internet connectivity (page where runs excalibur server needs to be reachable).

## Excalibur Dashboard - PAM 

Excalibur Dashboard is the interface for users to access Enterprise resources allocated to them (via PAM), review their own activity, security policy which is assigned to them and manage their own temporary or home locations. Administrators have full access to all sections of Excalibur Dashboard and can use it to set up and manage all aspects of its functionality. More info about Excalibur Dashboard is available in the Excalibur Dashboard manuals. Brief description of sections visible to every user:

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image24.png">
      <img alt="!Description" src="images/image24.png" />
    </a>
     </div>
</p>

- <img alt="!Description" src="images/image22.png" width="22px" /> Personal overview - contains information about user account, tokens and computers which the user uses as well as user’s activity and logged / recorded sessions.

- <img alt="!Description" src="images/image67.png" width="22px" /> Actions - list of all Actions taken by a user, such as Authentication, Authorization, Verification, Registration, Authentication, Factor reset, Tokenless, Authentication, Show Password and Set geofence.

- <img alt="!Description" src="images/image70.png" width="22px" /> Sessions - list of all Logged, Active, and Manual sessions, as well as their History.

- <img alt="!Description" src="images/image55.png" width="22px" /> PAM - provides web-based access to Enterprise resources – either directly acting as a HTML5 to other protocols proxy server (RDP, SSH, Telnet, VNC or even Browser access) or via dynamic port-forwarding that enables native clients such as RDP to access resources on the internal network via port forwarding on Excalibur PAM.

Users may be able to switch between roles (if they have multiple roles) via a selector on top left corner of the UI.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image34.png">
      <img alt="!Description" src="images/image34.png" />
    </a>
     </div>
</p>

Excalibur PAM considers all sessions “privileged” and by default recorded. Every action taken by the user is cryptographically signed to certify it was performed by the authenticated user. The effect of this is that there is continuous matching of every user action (as every user action and user PAM session is recorded and cryptographically signed) to strongly multi-factor authenticated identity. With no way to delegate access or claim it was some other user.

After successful login to Excalibur Dashboard, the default view is the User detail page. To display PAM resources click on PAM on the left menu. PAM page consists of the Resources and List tab, from where user can open assigned applications or review executed sessions. Administrator can create and manage PAM resources.

Users with elevated privileges can create temporary access to requested resources for users. The confirmation mail with instructions is sent to the user.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image27.png">
      <img alt="!Description" src="images/image27.png" />
    </a>
      <a href="images/image18.png">
      <img alt="!Description" src="images/image18.png" />
    </a>
     </div>
</p>

-   Resources tab - shows all Applications which are assigned to the user's account. By clicking on the desired icon, the selected connection will be opened in a new tab.  

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image4.png">
      <img alt="!Description" src="images/image4.png" />
    </a>
     </div>
</p>

-   List tab - shows all assigned resources and their type. If user clicks on <img alt="!Description" src="images/image66.png" width="22px"/> button, the connection will be established. By clicking on a specific application, further details will be shown (see section Application Details).

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image20.png">
      <img alt="!Description" src="images/image20.png" />
    </a>
     </div>
</p>

### Application Details

Sessions tab lists all the past and active user sessions as well as their start / end time.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image9.png">
      <img alt="!Description" src="images/image9.png" />
    </a>
     </div>
</p>

It’s also possible to filter Sessions by Account, Computer, Status or Start time in the top right corner.

All PAM sessions are by default recorded. By hovering over specified session, the :material-play-box:{: .play } button shows up. Click on :material-play-box:{: .play } to play the session. For SSH connections, it is also possible to download typescript and typescript timing information by clicking on the :material-download-box:{: .timeout } or <img alt="!Description" src="images/image1.png" width="22px"/> button.


<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image51.png">
      <img alt="!Description" src="images/image51.png" />
    </a>
    <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" />
    </a>
     </div>
</p>

Click on the :octicons-play-16: button to play the recorded session using web browser.


## RemoteApps 

### RDP example - Notepad RemoteApp 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image33.png">
      <img alt="!Description" src="images/image33.png" />
    </a>
     </div>
</p>

### SSH example - Remote shell 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image8.png">
      <img alt="!Description" src="images/image8.png" />
    </a>
     </div>
</p>

### PAM session termination 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image62.png">
      <img alt="!Description" src="images/image62.png" />
    </a>
     </div>
</p>

!!! note
    To conserve server resources, all RDP sessions have a one minute idle timeout

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image56.png">
      <img alt="!Description" src="images/image56.png" />
    </a>
     </div>
</p>

## Windows integration 

Excalibur Windows Operating System (OS) integration can be used for PAM resources too.. Excalibur PAM connects to the Server via RDP without any credentials (Network Level Authentication - NLA is disabled) - thus the Windows login screen will be shown. Notice the QR code in the top left corner of the login screen. If clicked-on Excalibur Credential Provider UI (CPUI) will be maximized. You can login to the machine by scanning the QR code exactly as when logging-in to the Excalibur Dashboard. This way zero-trust PAM can be created - a PAM that does not hold any user credentials at any time as authentication is performed directly in the OS where the user is logging-in. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image44.png">
      <img alt="!Description" src="images/image44.png" />
    </a>
      <a href="images/image29.png">
      <img alt="!Description" src="images/image29.png" />
    </a>
     </div>
</p>

## PAM Management 

Users with administrator privileges have the option to create and manage PAM resources. By clicking on the “+” button at the top right corner, administrator can create a new PAM resource. By clicking on the Edit / Delete button under the name of Application, administrator can edit or delete applications.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image32.png">
      <img alt="!Description" src="images/image32.png" />
    </a>
     </div>
</p> 

### How to add the new PAM application

Click on the “+” button and the setting tab of the new application shows up. Fill in all fields and save the new connection. By selecting the Type, additional fields show up.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image21.png">
      <img alt="!Description" src="images/image21.png" />
    </a>
     </div>
</p>

Basic setting tab.

#### SSH type

<table class="center">
  <tr>
    <th>Field</th><th>Description</th></tr>
  <tr>
    <td><b>Name</b></td><td>Name of application.</td></tr>
  <tr>
    <td><b>Type</b></td><td>SSH</td></tr>
  <tr>
    <td><b>Hostname</b></td><td>IP or hostname.</td></tr>
  <tr>
    <td><b>Port</b></td><td>Range 0 - 65535</td></tr>
  <tr>
    <td><b>Recording time limit</b></td><td>Time limit how long will be recorded session stored on the server.</td></tr>
  <tr>
    <td><b>Use Tresk</b></td><td>If you wish to use a Tresk check this box.</td></tr>
   <tr>
    <td><b>Username</b></td><td>Fill username as Authentication factor.</td></tr>
    <tr>
    <td><b>Command</b></td><td>Type required command.</td></tr>
  <tr>
    <td><b>Password/Passphrase</b></td><td>Fill Password/Passphrase as Authentication factor.</td></tr>
  <tr>
    <td><b>Private key</b></td><td>Fill your private key.</td></tr>
  <tr>
    <td><b>Use Excalibur managed credentials</b></td><td>If this option is checked, the access to the PAM resource is verified by the user.</td></tr>
  <tr>
    <td><b>Enable file transfer</b></td><td>If you want transfer file, check this option.</td></tr>
</table>

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image28.png">
      <img alt="!Description" src="images/image28.png" />
    </a>
     </div>
</p>

#### RDP type

<table class="center">
  <tr>
    <th>Field</th><th>Description</th></tr>
  <tr>
    <td><b>Name</b></td><td>Name of application.</td></tr>
  <tr>
    <td><b>Type</b></td><td>RDP</td></tr>
  <tr>
    <td><b>Hostname</b></td><td>IP or hostname.</td></tr>
  <tr>
    <td><b>Port</b></td><td>Range 0 - 65535</td></tr>
  <tr>
    <td><b>Recording time limit</b></td><td>Time limit how long will be recorded session stored on the server.</td></tr>
  <tr>
    <td><b>Use Tresk</b></td><td>If you wish to use a Tresk check this box.</td></tr>
  <tr>
    <td><b>Security</b></td><td>Any, NLA, NLA-EXT, TLS, RDP</td></tr>
  <tr>
    <td><b>Ignore certificate</b></td><td>needs to be checked if the Terminal Server does not use a trusted CA certificate or the CA certificate it uses was not manually imported into the Excalibur PAM.</td></tr>
  <tr>
    <td><b>RemoteApp</b></td><td>Fill application which will be used (ex. paint.exe).</td></tr>
  <tr>
    <td><b>RemoteApp dir</b></td><td>Fill destination where application is located.</td></tr>
  <tr>
    <td><b>RemoteApp args</b></td><td>Set arguments for application.</td></tr>
  <tr>
    <td><b>Domain</b></td><td>Fill domain.</td></tr>
  <tr>
    <td><b>Username</b></td><td>Fill username as Authentication factor.</td></tr>
  <tr>
    <td><b>Password/Passphrase</b></td><td>Fill Password/Passphrase as Authentication factor.</td></tr>
  <tr>
    <td><b>Use Excalibur managed credentials</b></td><td>If this option is checked, the access to the PAM resource is verified by the user.</td></tr>
  <tr>
    <td><b>Enable file transfer</b></td><td>If you want transfer file, check this option.</td></tr>
</table>

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image60.png">
      <img alt="!Description" src="images/image60.png" />
    </a>
     </div>
</p>

Notice the separated Domain and Username fields - do not enter the
domain name in the username field - always use the separate input
elements

RDP PAM configuration description can be found in [Excalibur PAM - RDP connection setup](../../setup/excalibur-pam-rdp-connection-setup/) manual

#### VNC type

<table class="center">
  <tr>
    <th>Field</th><th>Description</th></tr>
  <tr>
    <td><b>Name</b></td><td>Name of application.</td></tr>
  <tr>
    <td><b>Type</b></td><td>VNC</td></tr>
  <tr>
    <td><b>Hostname</b></td><td>IP or hostname.</td></tr>
  <tr>
    <td><b>Port</b></td><td>Range 0 - 65535</td></tr>
  <tr>
    <td><b>Recording time limit</b></td><td>Time limit how long will be recorded session stored on the server.</td></tr>
  <tr>
    <td><b>Use Tresk</b></td><td>If you wish to use a Tresk check this box.</td></tr>
  <tr>
    <td><b>Encodings</b></td><td>Format which will be used.</td></tr>
  <tr>
    <td><b>Password/Passphrase</b></td><td>Fill Password/Passphrase as Authentication factor.</td></tr>
  <tr>
    <td><b>Use Excalibur managed credentials</b></td><td>If this option is checked, the access to the PAM resource is verified by the user.</td></tr>
  <tr>
    <td><b>Enable file transfer</b></td><td>If you want to transfer file, check this option and fill the fields below.</td></tr>
</table>

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image41.png">
      <img alt="!Description" src="images/image41.png" />
    </a>
     </div>
</p>

#### WEB type

Web type uses a HTTP Proxy protocol and provides an accesss to resources with recording of user's activity.

<table class="center">
  <tr>
    <th>Field</th>
    <th>Description</th>
  </tr>
  <tr>
    <td><b>Name</b></td>
    <td>Name of application.</td>
  </tr>
  <tr>
    <td><b>Type</b></td>
    <td>WEB</td>
  </tr>
  <tr>
    <td><b>Hostname</b></td>
    <td>IP or hostname. Type with protocol e.g. https://</td>
  </tr>
  <tr>
    <td><b>Recording time limit</b></td>
    <td>Time limit how long will be recorded session stored on the server.</td>
  </tr>
</table>

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image71.png">
      <img alt="!Description" src="images/image71.png" />
    </a>
     </div>
</p>

#### Tresk 

TRESK allows access to any Target inside the Intranet with almost zero infrastructure or policy (re)configuration. TRESK is responsible for establishing and managing connections between Target and TRESK-Server, either via TRESK-Client or TRESK-V3-VM. For more information about TRESK see [Tresk Manual](../../whitepapers/excalibur-tresk-whitepaper/README.md)

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image63.png">
      <img alt="!Description" src="images/image63.png" />
    </a>
     </div>
</p>

If you want to use tresk, just check the “Use tresk”

#### Managed credentials

Excalibur allows you to set static credentials for access to the PAM resource or use managed credentials for access to the PAM resource. Managed credentials means that user’s credentials are automatically managed for the PAM resource. Each user’s access must be manually verified. User confirms the PUSH notification on the token, and provides factors for access to the PAM resource.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image49.png">
      <img alt="!Description" src="images/image49.png" />
    </a>
      <a href="images/image47.png">
      <img alt="!Description" src="images/image47.png" />
    </a>
  </div>
</p>

##### Expired / Static password

When the password is expired or reseted, Excalibur asks you to provide a new password. After successful change, close the PAM session tab and open the new. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image72.png">
      <img alt="!Description" src="images/image72.png" />
    </a>
      <a href="images/image73.png">
      <img alt="!Description" src="images/image73.png" />
    </a>
      <a href="images/image74.png">
      <img alt="!Description" src="images/image74.png" />
    </a>
     </div>
</p>

Excalibur informs you if the password is incorrect or does not meet the password policy requirements.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image75.png">
      <img alt="!Description" src="images/image75.png" />
    </a>
      <a href="images/image76.png">
      <img alt="!Description" src="images/image76.png" />
    </a>
  </div>
</p>

Authorization to the PAM resource as well as access with incorrect credentials are recorded into tabs.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image36.png">
      <img alt="!Description" src="images/image36.png" />
    </a>
      <a href="images/image036.png">
      <img alt="!Description" src="images/image036.png" />
    </a>
     </div>
</p>

#### RSA SecurID

Excalibur PAM allows use an additional authentication such as SecurID. This solution is based on RADIUS protocol. To use the SecurID is necessary to create component for SecurID and following to set additional authentication.

Click on the Components on the left menu and create a new Radius client component and define fields:

<table class="center">
  <tr>
    <th>Field</th><th>Description</th>
  </tr>
  <tr>
    <td><b>Component name</b></td><td>Name of component.</td>
  </tr>
  <tr>
    <td><b>Platform</b></td><td>Select Radius client.</td>
  </tr>
  <tr>
    <td><b>Secret</b></td><td>Type Secret.</td>
  </tr>
  <tr>
    <td><b>IP</b></td><td>Address of the RADIUS server where the OTP code from the RSA SecureID token is verified.</td>
  </tr>
</table>

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image43.png">
      <img alt="!Description" src="images/image43.png" />
    </a>
     </div>
</p>

When the component is created, check “Use additional radius authentication” for the specific PAM resource and save the changes. From this moment, each access to the PAM resource requires an OTP code from the RSA SecureID token.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image53.png">
      <img alt="!Description" src="images/image53.png" />
    </a>
      <a href="images/image45.png">
      <img alt="!Description" src="images/image45.png" />
    </a>
     </div>
</p>

### How to edit PAM application 

If the application's settings is necessary to change, click on the Edit button, edit settings and save changes.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image58.png">
      <img alt="!Description" src="images/image58.png" />
    </a>
     </div>
</p>

### How to delete PAM application 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image50.png">
      <img alt="!Description" src="images/image50.png" />
    </a>
     </div>
</p> 

### How to assign PAM application to user 

Excalibur is configured via Groups allowing for matching a user group (defined for example by an LDAP filter) to a particular security policy and a particular group of published PAM resources. First step is to assign the new PAM connection to a computer group. Click on Computers groups on the left menu and select or create the Computer group. Fill the name of the application to the Clients field and save it.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image30.png">
      <img alt="!Description" src="images/image30.png" />
    </a>
     </div>
</p> 

The next step is to assign the Computer group to the User Group. Click on Users groups on the left menu and create or select the User group. By clicking on the selected user group, the group details show up. Select Computers tab and click on the “+” button to add Computer group to User group. Select the group or groups and confirm by the Add button. When necessary to unassign the computer group, click on the “-” button and select groups which you want to unassign and confirm change.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image40.png">
      <img alt="!Description" src="images/image40.png" />
    </a>
      <a href="images/image19.png">
      <img alt="!Description" src="images/image19.png" />
    </a>
      <a href="images/image13.png">
      <img alt="!Description" src="images/image13.png" />
    </a>
     </div>
</p>

### How to see what another user is doing 1

Excalibur PAM provides an option to see activity of another user during the user's PAM session. Click on the List tab on the PAM section, click on the required PAM resource and PAM details show up. Hover over the required active PAM session and buttons show up. Click on :fontawesome-solid-eye:{: .share } button and you will attached on selected PAM session in new tab. In this case, you can not interact with the PAM resource. You can only see what another user is doing. 

!!! Note
    HTTP proxy session can not be previeved 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image59.png">
      <img alt="!Description" src="images/image59.png" />
    </a>
      <a href="images/image059.png">
      <img alt="!Description" src="images/image059.png" />
    </a>
     </div>
</p>

### How to see what another user is doing 2

The active PAM sessions can be previewed in Mosaic tab. In case that the PAM session is closed / opened then preview screen is automatically removed / added. Preview screen contains: Name of user who works in PAM resource, Name of the PAM resource, date and time. As in a previous chapter, the event of attaching to the PAM session is recorded in the Incident tab of the specific PAM resource. Manager can attach to subordinates session. Administrator and Service Desk can attach to all sessions

!!! Note
    HTTP proxy session can not be previeved. 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image81.png">
      <img alt="!Description" src="images/image81.png" />
    </a>
     </div>
</p>

### How to transfer file (SSH example) 

PAM resources provide an option to transfer files. If file transfer is needed, <b>Enable sftp</b> has to be ticked and <b>File browser root directory</b> has to be setup.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image61.png">
      <img alt="!Description" src="images/image61.png" />
    </a>
     </div>
</p>

Launch the desired SSH application, and the connection is opened in a new tab. At the top of the application session’s tab is the setting bar. Click on the :octicons-gear-16: button and panel on the left side shows up.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image35.png">
      <img alt="!Description" src="images/image35.png" />
    </a>
      <a href="images/image11.png">
      <img alt="!Description" src="images/image11.png" />
    </a>
     </div>
</p>

Click on device and select destination where you want to upload/download the file. If you want to download a file, double click on the selected file, and the file is  downloaded immediately. To upload a file, select the destination where you want to upload the file and click on the Upload button. Select the desired file and upload it. Files which are uploaded, they are impossible to delete without elevated privileges. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image15.png">
      <img alt="!Description" src="images/image15.png" />
    </a>
      <a href="images/image26.png">
      <img alt="!Description" src="images/image26.png" />
    </a>
      <a href="images/image48.png">
      <img alt="!Description" src="images/image48.png" />
    </a>
     </div>
</p>

### How to download file (RDP example) 

Principle of the file transfer on an RDP connection is the same as SSH. If it is needed to download a file from another destination as is set on PAM Setting, copy required file to “Shared drive on Excalibur” at the first /you can found it in This PC window/, and then copy file to Download folder. The file is downloaded to your computer immediately.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image6.png">
      <img alt="!Description" src="images/image6.png" />
    </a>
     </div>
</p>

### How to review and download transferred file 

Excalibur PAM displays all files which are transferred by users in PAM sessions. Each role has presetted rules to show transferred files. For Administrators, Service desks and Auditors are shown all files, managers have access to their own and subordinate’s files. Users have access to their own files only. The transferred files are stored in the internal Excalibur space, regardless of the recorded sessions. Files are still available after deleting a sessions.   

Switch to File transfers tab on PAM section and there is a list of transferred files with further information about file and its destination; user who upload/download file; client; date and time of transfer. By clicking on the specific file or :fontawesome-solid-download:{: .download } / :fontawesome-solid-upload:{: .upload } button, the file is downloaded immediately. By clicking on the user name or client, further information is shown.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image2.png">
      <img alt="!Description" src="images/image2.png" />
    </a>
     </div>
</p>


### How to use clipboard (RDP)

Some browsers /FF etc/ do not support to use the shortcuts for straight copying text via browser to the target. Due to this fact, the PAM has integrated Clipboard from where it is possible to copy required text. If you wish to copy text to the target, select required text, click on the setting button at the top of the target screen and copy paste it to the Clipboard. Close the left panel with Clipboard and right click on required place on target  to paste text. To copy text from the target, select text and right click on it. Choose copy or cut and click on the setting button at the top of the target screen. The selected text is located in Clipboard from where it is possible to copy it to the PC /on SSH target the text is copyied by selecting text/.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image16.png">
      <img alt="!Description" src="images/image16.png" />
    </a>
      <a href="images/image52.png">
      <img alt="!Description" src="images/image52.png" />
    </a>
     </div>
</p>

### How to use a Virtual keyboard

In some cases is not possible to use a straight shortcuts from the user's keyboard. Due this fact Excalibur allows to use a virtual keyboard by which is possible to insert a shortcuts such as CTR+ALT+DEL, ALT+TAB etc. To activate a Virtual keyboard, open the session settings and click on **On-screen keyboard** and Virtual keyboard shows up. Close the session settings. By clicking on required combination of keys you are able to insert a shortcut. Yellow lightened keys mean that keys are holded and user can insert alphanumerical keys from virtual or own keyboard. Virtual keyboard allows to switch to another keyboard language. To change keyboard language, click on the selector located in the right top corner of virtual keyboard. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image77.png">
      <img alt="!Description" src="images/image77.png" />
    </a>
      <a href="images/image78.png">
      <img alt="!Description" src="images/image78.png" />
    </a>
     </div>
</p>


### How to search word in performed session 

Excalibur PAM allows you to find a full word which is inserted by the user during the PAM session. Each role has presetted rules of searching. Administrators, Service desks and Auditors can search words in all PAM sessions, managers can search in their own and subordinate’s PAM sessions. Users can search in their own sessions only.

Switch to Fulltext search tab and type the required word to search bar. Sessions with required word are shown immediately. The shown sessions consist of the user’s name who performed the session; Account; Computer which describes used PAM application; Location from where the session is performed, start/end date and time, and occurrence of the word in PAM session. By clicking on a specific item, further information is shown.

All sessions are recorded in real time and Excalibur allows you to define specific keywords which can detect the user’s potentially dangerous behavior and trigger defined automatic actions such as email notification and / or session termination.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image69.png">
      <img alt="!Description" src="images/image69.png" />
    </a>
      <a href="images/image38.png">
      <img alt="!Description" src="images/image38.png" />
    </a>
     </div>
</p>

Hover by mouse cursor over the required session and click on the :material-play-box:{: .play } button, to play the required session. Blue highlighted interval on the timeline is the place of the required keyword you search.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image3.png">
      <img alt="!Description" src="images/image3.png" />
    </a>
     </div>
</p>

### Anomaly detection

Excalibur PAM is able to monitor the user input and terminate the session when the system detects potentially dangerous behavior. Administrator can define the action - what happens with session such as termination and/or notification etc,

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image42.png">
      <img alt="!Description" src="images/image42.png" />
    </a>
     </div>
</p>

To add a rule for detection, click on the + button and define the fields:

<table class="center">
  <tr>
    <th>Field</th><th>Description</th>
  </tr>
  <tr>
    <td><b>Name</b></td><td>Name of the rule.</td>
  </tr>
  <tr>
    <td><b>Action</b></td><td>Terminate, Incident, Notice</td>
  </tr>
  <tr>
    <td><b>Rule</b></td><td>Type the rules which will be detected. For example: pwd=/var/log AND cmd=rm.</td>
  </tr>
  <tr>
    <td><b>PAM resource</b></td><td>ASelect PAM resources to apply rules for detection.</td>
  </tr>
</table>

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image39.png">
      <img alt="!Description" src="images/image39.png" />
    </a>
     </div>
</p>

To show detail of the rule, click on the specific rule and detail shows up. History tab shows a list of detected incidents.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image10.png">
      <img alt="!Description" src="images/image10.png" />
    </a>
     </div>
</p>

### How to get logs from the PAM session
  
When PAM resource setup is incorrect or anything happens with the connection, then you are informed on PAM tab. To show logs click on **Show logs**.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image79.png">
      <img alt="!Description" src="images/image79.png" />
    </a>
      <a href="images/image80.png">
      <img alt="!Description" src="images/image80.png" />
    </a>
     </div>
</p>

## RDP proxy connection

The native Remote client can be used for Excalibur PAM RDP proxy connection, which provides text clipboard and file transfer drive / folder sharing. All proxy sessions are recorded by default.

### How to enable file transfer via RDP proxy

Create a folder named file\_transfer in the drive / folder that you are sharing via RDP/. In this folder the subfolder “Down” should be automatically created when the RDP session will be active. If you wish to upload files via RDP, create a subfolder named “Up”. Everything in the subfolder “Up” will be synchronized from the RDP client to the RDP target. Everything in the subfolder “Down” will be synchronized from the RDP target to the RDP client

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image57.png">
      <img alt="!Description" src="images/image57.png" />
    </a>
     </div>
</p>

The following step is to enable local devices and interfaces in the Remote client. Make sure printers are NOT shared, else file transfer will not work

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image001.png">
      <img alt="!Description" src="images/image001.png" />
    </a> 
    <p>Click on "Show Options"</p>
      <a href="images/image002.png">
      <img alt="!Description" src="images/image002.png" />
    </a>
    <p>Switch to "Local Resources" tab</p>
      <a href="images/image003.png">
      <img alt="!Description" src="images/image003.png" />
    </a>
    <p>Uncheck "Printers" and check "Clipboard". Click on "More" button.</p>
      <a href="images/image004.png">
      <img alt="!Description" src="images/image004.png" />
    </a>
    <p>Select "Drivers"</p>
     </div>
</p>

### Login with PAM RDP proxy

As is described in the previous chapter, the native Remote client can be used for connection to Excalibur PAM RDP proxy. Fill in the address of the host where the client will be connected, click on the Connect button and Excalibur PAM RDP proxy window is shown.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image68.png">
      <img alt="!Description" src="images/image68.png" />
    </a>
     </div>
</p>

Fill in the address of the required target and credentials to access to target and confirm connection by scanning QR code. Now, you should be connected to the target.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image31.png">
      <img alt="!Description" src="images/image31.png" />
    </a>
     </div>
</p>

### File transfer and Clipboard

As is described in the previous chapter, everything in the subfolder “Up” will be synchronized from the RDP client to the RDP target. Everything in the subfolder “Down” will be synchronized from the RDP target to the RDP client. The file\_transfer folder on RDP target  is localized as a shareable device.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image7.png">
      <img alt="!Description" src="images/image7.png" />
    </a>
     </div>
</p>

Excalibur PAM allows use the keyboard shortcuts (CTRL+C, CTRL+X, CTRL+V) to transfer text between RDP client and RDP target.

## Further materials

[Excalibur User Manual](../../getting-started/excalibur-user-manual/README.md)

[Excalibur User Dashboard Manual](../../getting-started/excalibur-user-dashboard-manual/README.md)

[Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)

[Excalibur White Paper](../../whitepapers/excalibur-whitepaper/README.md)

[Excalibur FAQ](../../faq/excalibur-faq/README.md)