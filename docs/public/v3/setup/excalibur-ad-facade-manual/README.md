# Active Directory Facade manual

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Introduction

### Glossary

This document uses the following terms:

<table class="center">
  <tr><th>Term</th><th>Description</th></tr>
  <tr><td><b>Excalibur AD Facade</b></td><td>Excalibur Active Directory Facade component (part of Excalibur product)</td></tr>
  <tr><td><b>AD</b></td><td>Active Directory</td></tr>
  <tr><td><b>DC</b></td><td>Domain Controller</td></tr>
  <tr><td><b>LDAP</b></td><td>Lightweight Directory Access Protocol</td></tr>
  <tr><td><b>DRSR Microsoft’s</b></td><td>Directory Replication Service Remote Protocol</td></tr>
  <tr><td><b>Sid</b></td><td>Security identifier</td></tr>
  <tr><td><b>objectGUID</b></td><td>Object’s globally unique identifier</td></tr>
  <tr><td><b>MSA</b></td><td>Managed Service Account</td></tr>
  <tr><td><b>gMSA</b></td><td>Group Managed Service Account</td></tr>
  <tr><td><b>SCM</b></td><td>Service Control Manager</td></tr>
  <tr><td><b>GUI</b></td><td>Graphical User Interface</td></tr>
  <tr><td><b>OU</b></td><td>Organizational Unit</td></tr>
</table>

### Overview

Excalibur Active Directory Facade (Excalibur AD Facade) is one of Excalibur product components, which is deeply integrated into Active Directory (AD), through LDAP v3 protocol and Microsoft Directory Replication Service (DRS) Remote Protocol.

Excalibur AD Facade connects to Excalibur Server via secure mutually authenticated WebSocket channel. Thus, there is no security risk of malicious software to connect to Facade and compromise Active Directory. Excalibur Server cannot connect to Excalibur AD Facade, only Excalibur AD Facade to Excalibur Server - notice the one-directionality.

Excalibur AD Facade provides ability to query basic information about AD Users, Computers and their Groups for Excalibur. Facade does not manipulate data in AD in any way. No create, modify or delete operations are possible. Facade performs verification of information received in requests against AD (such as user / computer name, Sid, objectGUID etc.) and finally - performs cryptographic (PKI multi-signature) operations essential for Excalibur to work properly, guaranteeing overall system soundness and integrity.

!!! example "Active Directory Attributes used"
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-objectguid  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-displayname  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-givenname  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-samaccountname  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-mail  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-useraccountcontrol  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-manager  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-primarygroupid  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-memberof  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-operatingsystem  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-operatingsystemversion  
    https://docs.microsoft.com/en-us/windows/win32/adschema/a-member  

## Custom AD Attributes

In case you want to use the Facade AD Location Provider it is necessary to define new attributes on the `User` object.  

List of custom attributes:

<table class="center">
<tr><th>Common Name (Syntax)</th><th>Value Format</th><th>Description</th></tr>
<tr>
<td>locationPrimary<br/>(Unicode String)<br/><br/>locationSecondary<br/>(Unicode String)<br/></td><td><i>lat: ±DDD.DDDD; lon: ±DDD.DDDD; rad: DDDD</i></td>
<td>
lat,lon are decimal numbers where the separator is a <b>dot</b> with max. 8 decimal places<br/>lat is the value in the interval <b>-90 to 90</b></br>
lon is a value in the interval <b>-180 to 180</b><br/>extra white characters are ignored</br>the value of rad is represented by a (non-negative) natural number in <b>metres</b>
</td>
</tr>
<tr><td colspan="3">OID: 1.2.840.113556.1.8000.2554.2594.21481.27187.18846.44608.13674462.9647146<br/>
OID: 1.2.840.113556.1.8000.2554.5811.15531.31011.17471.47224.359266.11202200</td></tr>
<tr>
<tr>
<td>locationMode<br/>(Unicode String)</td>
<td><i>loose | normal</i></td>
<td>
<b>loose</b> - Location factor is checked during authentication, but its not used as policy rule. Appropriate warning is shown on users token.
<br/><b>normal</b> - Authentication is fully driven by security policies defined within Excalibur Enterprise
</td>
</tr>
<tr><td colspan="3">OID: 1.2.840.113556.1.8000.2554.58213.64550.40158.19983.40270.3342522.15868327</td></tr>
<tr>
<td>workhoursStart<br/>(Unicode String)<br/><br/>workhoursEnd<br/>(Unicode String)<br/></td>
<td><i>DDDDD</i></td>
<td>
seconds since start of a day (min. 1, max. 86399)
</td>
</tr>
<tr><td colspan="3">
OID: 1.2.840.113556.1.8000.2554.64687.12565.46512.19020.36020.6997764.12726307<br/>
OID: 1.2.840.113556.1.8000.2554.2679.41895.37028.17578.39270.1189619.14017112
</td></tr>

</table>

## Excalibur AD Facade installation

Excalibur AD Facade is shipped as signed Windows installer package (\*.msi), which is preconfigured for each company. When installing Excalibur AD Facade installer package must be run under account with elevated privileges (domain Administrator) and on a computer, that is domain joined.

### Installation on Active Directory Domain Controller

Simplest solution is to install Excalibur AD Facade directly on the Active Directory server running Microsoft Windows Server 2008 R2 or newer. In that case Excalibur AD Facade service is running under Local System account with all required permissions, thus no additional configuration is necessary.

!!! attention
    Excalibur AD Facade can be installed with Local System account as its log on account only on AD DC. On any other computer that is not DC, Local System account does not have sufficient privileges within domain for Excalibur AD Facade to work properly. 

After running Excalibur AD Facade installer package, familiar “Welcome” dialog will pop-up. Simply proceed to the next step by clicking on the “Next” button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image3.png">
      <img alt="!Description" src="images/image3.png" />
    </a>
     </div>
</p> 

In the next step accepting license agreement is required, before continuing. To proceed next in the installation process, choose “I accept the terms in the license agreement” and click “Next”.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image2.png">
      <img alt="!Description" src="images/image2.png" />
    </a>
     </div>
</p> 

In the next step choose “Local System Account” option and click “Next” button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image16.png">
      <img alt="!Description" src="images/image16.png" />
    </a>
     </div>
</p> 

After this step, dialog with installation progress is displayed. After installation Excalibur AD Facade is installed and running already.

#### Installation on domain joined computer 

##### Installation under domain account

Excalibur AD Facade can in theory be installed on domain joined computer, under domain account, in a similar manner as under Managed Service Account, but it is not recommended due to the following reasons:

-   When using a normal domain account as a service log on account, every time password is expired, Administrator must set a new password for account and login again with new password into domain joined computer running Excalibur AD Facade. Meanwhile Excalibur AD Facade will not work properly.
-   Issue described above can be avoided by setting acomplex password to the domain account and disabling its password expiration, which we also consider as a security risk.
-   In case Excalibur AD Facade service will logon as domain account, credentials to that account must be entered during installation and provided to Service Control Manager (SCM). Even though SCM holds password stored in a secure portion of the  registry for normal domain account, it is nevertheless subject to attack.

We strongly recommend installing Excalibur AD Facade with Group Managed Service Account configured as its logon account.

When installing Excalibur AD Facade to log on as a regular domain account, account must have Log on as a Service right.

##### Installation under Group Managed Service Account

To avoid security issues mentioned in the previous section, Microsoft has introduced Active Directory Group Managed Service Accounts (gMSA’s), which are some sort of combination of computer and user account.

Key features of gMSA are:

-   No password management is required. gMSA uses a complex, random, 120-characters long password and change it automatically when it     reaches the domain or computer password expiration date. 
-   gMSA’s cannot be used for interactive logons.
-   gMSA can be used only with the set of computers specified during its creation.

!!! attention
    Group Managed Service Accounts must be created on server which is Active Directory Domain Controller! 

Installing Excalibur AD Facade on domain joined computer, which is not Active Directory Domain Controller (DC), under Managed Service Account requires few additional configuration steps. In this scenario the target computer must be running Microsoft Windows Server 2008 R2 or Microsoft Windows 7 SP1 Professional / Enterprise edition and newer.  

For gMSA creation no GUI exists. Instead Windows PowerShell command prompt must be used. To create AD gMSA for Excalibur AD Facade on an AD server, Active Directory module for Windows PowerShell (part of Remote Server Administration Tools (RSAT)) must be installed first. If already installed, you can skip the next step.

###### Installing Active Directory module for Windows PowerShell on Active Directory server

On Microsoft Windows Server 2016 open **Server Manager** application. In application menu click **“Manage”** and in submenu click **“Add roles and features”** 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image24.png">
      <img alt="!Description" src="images/image24.png" />
    </a>
     </div>
</p> 

In the **“Add roles and features Wizard”** click on the **“Next”** button until on the “Features”  page. On the “Features” page make sure **“Active Directory module for Windows PowerShell”** (under Remote Server Administration Tools -\> AD DS and AD LDS Tools) is checked.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image25.png">
      <img alt="!Description" src="images/image25.png" />
    </a>
      <a href="images/image33.png">
      <img alt="!Description" src="images/image33.png" />
    </a>
      <a href="images/image35.png">
      <img alt="!Description" src="images/image35.png" />
    </a>
      <a href="images/image19.png">
      <img alt="!Description" src="images/image19.png" />
    </a>
      <a href="images/image21.png">
      <img alt="!Description" src="images/image21.png" />
    </a>
  </div>
</p>

To install this feature, proceed with the **“Next”** button to the **“Confirmation”** page and commit with the **“Install”** button.

Check the installation result for success.

To install this feature on Windows Server which is not Windows Server 2016, follow instructions on Microsoft support page:

[https://support.microsoft.com/en-us/help/2693643/remote-server-administration-tools-rsat-for-windows-operating-systems](https://support.microsoft.com/en-us/help/2693643/remote-server-administration-tools-rsat-for-windows-operating-systems) 

###### Creating Group Managed Service Account in Active Directory

As mentioned earlier in this manual, gMSA’s can be created only by using Windows PowerShell command prompt. Command prompt must be run under elevated privileges (domain Administrator).

Before creating gMSA on AD DC, importing Active Directory module for Windows PowerShell is required with the following command.

``` c++
Import-Module ActiveDirectory 
```

After successful module import, gMSA can be added by running the following command in the PowerShell console.

``` c++
New-ADServiceAccount
  -Name "Excalibur"
  -DNSHostName " STAGINGAD.XCLBR.STAGING"
  -PrincipalsAllowedToRetrieveManagedPassword "CN=PAC,CN=Computers,DC=XCLBR,DC=STAGING"
  -Enabled $true
```
<table class="center">
  <tr><th>Parameter</th><th>Description</th></tr>
  <tr><td><b>Name</b></td><td>parameter should be account name, that will be simple to identify within AD. After creation gMSA is automatically suffixed with \$ (dollar sign) and used as sAMAccountName for newly created gMSA.</td></tr> 
  <tr><td><b>DNSHostName</b></td><td>is required to create gMSA instead of simple MSA. This parameter should be FQDN of DC, where gMSA is created.</td></tr>
  <tr><td><b>PrincipalsAllowedToRetrieveManagedPassword</b></td><td>is a comma separated set of machine FQDN’s allowed to use this gMSA.</td></tr>
  <tr><td><b>Enabled</b></td><td>flag simply tells cmdlet to enable gMSA after creation</td></tr>
</table>

Whole documentation to the New-ADServiceAccount cmdlet can be found [here](https://docs.microsoft.com/en-us/powershell/module/activedirectory/new-adserviceaccount?view=windowsserver2019-ps).

###### Configure required permissions for Group Managed Service Account

Excalibur AD Facade requires permissions for replicating changes from AD. Replicating changes enables Excalibur AD Facade to collect information about organizational units, where user objects are stored and about user groups as well. This information is sent to Excalibur Server and subsequently used in Excalibur Dashboard for inviting users, creating groups, policies etc. It is necessary for Excalibur to work properly thus it is a must.

Excalibur AD Facade also requires permission to replicate all changes from AD. This permission is used during validating account credentials. Instead of passwords, NTLM hashes are sent to facade and are compared against replicated NTLM hashes from AD. NTLM hashes are NOT stored by facade. Hashes are replicated only for time required to validate an account.

To configure these permissions for gMSA, open Active Directory Users and Computers administrative tool on AD DC. After launch, make sure “Advanced Features” under “View” menu is checked for advanced features became available during configuration.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image18.png">
      <img alt="!Description" src="images/image18.png" />
    </a>
     </div>
</p> 

Next invoke context menu by right-clicking on the root of your domain and select “Properties”.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image10.png">
      <img alt="!Description" src="images/image10.png" />
    </a>
     </div>
</p>  

In the “Properties” dialog navigate to the “Security” tab and click on “Add…” button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image11.png">
      <img alt="!Description" src="images/image11.png" />
    </a>
     </div>
</p>  

In the displayed dialog for selecting security objects click “Object Types…” button.  

 <p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" />
    </a>
     </div>
</p> 

In dialog “Object Types” make sure “Service Accounts” is checked. And confirm with the “OK” button. This will ensure that in the next step checking names will search specified account name in service accounts as well.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image32.png">
      <img alt="!Description" src="images/image32.png" />
    </a>
     </div>
</p> 

Next, write the name of the created gMSA into “Enter the object names to select” field (in this manual we created gMSA with name “Excalibur”) and click on “Check Names” button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image6.png">
      <img alt="!Description" src="images/image6.png" />
    </a>
     </div>
</p> 

After “Check Names” is clicked, name of gMSA should be automatically changed to one found, in this case “Excalibur\$”. Make sure gMSA account is suffixed with dollar sign, as mentioned before, this is the identifier for managed service accounts and dollar sign is automatically suffixed during account creation.

In case multiple accounts with a name similar to “Excalibur” is found, following dialog should appear.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image30.png">
      <img alt="!Description" src="images/image30.png" />
    </a>
     </div>
</p> 

Just make sure to select one with a dollar sign suffixed Logon Name and click on the “OK” button.

After success gMSA should appear in the security object list. Select gMSA within the list and in Permissions list below make sure to check Allow on “Read” permission.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image15.png">
      <img alt="!Description" src="images/image15.png" />
    </a>
     </div>
</p> 

Scroll permissions list down and check allow on “Replicating Directory Changes” and “Replicating Directory Changes All” permissions as well. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image9.png">
      <img alt="!Description" src="images/image9.png" />
    </a>
     </div>
</p> 

Click on the “Apply” button then click “OK”. Created gMSA will now have sufficient rights for Excalibur AD Facade to work properly.

###### Installing Group Managed Service Account on target computer 

Before installing gMSA on the target computer, Active Directory module for Windows PowerShell (RSAT) must be installed.

Before installing gMSA, importing Active Directory module for Windows PowerShell in PowerShell command prompt is required with the following command.

``` c++
Import-Module ActiveDirectory 
```

After successful import, run the following command to install gMSA on the target computer. Provide “Identity” parameter with the same name of gMSA, that were created on AD DC.

``` c++
Install-ADServiceAccount -Identity "Excalibur" 
```
Test gMSA by running the following command. Result should be \$True in case everything is configured properly.

``` c++
Test-ADServiceAccount -Identity "Excalibur" 
```

###### Running Excalibur AD Facade installer package {#h.489dwmfo7imu .c22}

After running Excalibur AD Facade installer package on target machine, familiar dialog will pop-up. Simply proceed to the next step by clicking on the “Next” button.
 
<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image3.png">
      <img alt="!Description" src="images/image3.png" />
    </a>
     </div>
</p> 

In the next step accepting license agreement is required, before continuing. To proceed to the next in installation process, choose “I accept the terms in the license agreement” and click on the “Next”. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image2.png">
      <img alt="!Description" src="images/image2.png" />
    </a>
     </div>
</p> 

On the next dialog choose the “Group Managed Service Account” option. Enter gMSA name (down-level logon name in form DOMAIN\\Account\$) into “Account name” field. Don’t forget to write gMSA name suffixed with \$ (dollar sign). Double check gMSA name is correct and proceed with the“Next” button to the next dialog.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image7.png">
      <img alt="!Description" src="images/image7.png" />
    </a>
     </div>
</p> 

Step over this dialog by hitting “Install” button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image12.png">
      <img alt="!Description" src="images/image12.png" />
    </a>
     </div>
</p>  

After successful installation “Completed” dialog will appear with information about successful installation. To close the wizard, click on the “Finish” button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image29.png">
      <img alt="!Description" src="images/image29.png" />
    </a>
     </div>
</p>  

At this moment, when installation was successful, Excalibur AD Facade is installed and running. This can be checked in “Services” tool, that Excalibur AD Facade service is installed, in running state and logged on as created gMSA.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image23.png">
      <img alt="!Description" src="images/image23.png" />
    </a>
     </div>
</p> 


###  How to uninstall Excalibur AD Facade
To uninstall Excalibur AD Facade there is no special step needed. Go to Apps / Programs in your system and uninstall facade by clicking on it and confirm uninstall.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image8.png">
      <img alt="!Description" src="images/image36.png" />
    </a>
    </div>
</p>

### Facade runs but doesn’t connect 

Facade starts under gMSA and sometimes is launched earlier than Active Directory. SCM tries to launch service, but can’t verify service account (event viewer shows that account has not been found) and doesn’t allow it. To resolve this problem, reboot the facade.

### Enable / Disable interactive Ctrl+Alt+Del logon  

#### Global enabling / disabling 

To globally enable / disable of required Ctrl+Alt+Del logon, login to server and launch Server manager.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image27.png">
      <img alt="!Description" src="images/image27.png" />
    </a>
     </div>
</p> 

Click on the Tools on right side and select Group Policy Management

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image22.png">
      <img alt="!Description" src="images/image22.png" />
    </a>
     </div>
</p> 

Find the Default Domain policy of your domain on the left side, right click on Default Domain policy and select Edit. New window shows up.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image31.png">
      <img alt="!Description" src="images/image31.png" />
    </a>
      <a href="images/image8.png">
      <img alt="!Description" src="images/image8.png" />
    </a>
     </div>
</p>  

Execute double click on Computers Configuration \> Policies \> Windows Settings \> Security Settings \> Local Policies \> Security Options  

There is a list of security options. Find “Interactive logon: Do not require Ctrl+Alt+Del” and open it. If it is necessary to disable Ctrl+Alt+Del logon, set it for Enable. If it is necessary to enable Ctrl+Alt+Del logon, set it Disable.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image1.png">
      <img alt="!Description" src="images/image1.png" />
    </a>
      <a href="images/image17.png">
      <img alt="!Description" src="images/image17.png" />
    </a>
     </div>
</p>  

By default, changes will be applied after reboot of server / pc client. If is necessary to apply changes without reboot, launch command prompt on server, and run the following command:

```
  “gpupdate /force”
```

After successful loading of policies, run this command on the PC client too.

## Further materials

[Excalibur Whitepaper](../../whitepapers/excalibur-whitepaper/README.md)

[Excalibur Deployment Documentation](../../setup/excalibur-deployment-documentation/README.md)

[Excalibur FAQ](../../faq/excalibur-faq/README.md)

[Excalibur Dashboard Administrator Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)