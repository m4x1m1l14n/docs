# PAM - RDP connection setup

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Default Settings 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image3.png">
      <img alt="!Description" src="images/image3.png" width="80%" />
    </a>
  </div>
</p>

By default RDP / Terminal Server utilizes Security Layer: Negotiate with Client Compatible Encryption Level and Network Level Authentication (NLA) enabled.


The corresponding Excalibur PAM settings would be:

Security: any

Ignore certificate - needs to be checked if the Terminal Server does not use a trusted CA certificate or the CA certificate it uses was not manually imported into the Excalibur PAM 

Tresk - needs to be checked if target is in the network segment where tresk VM is located

!!! note
    Notice the separated Domain and Username fields - do not enter the domain name in the username field - always use the separate input elements

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image6.png">
      <img alt="!Description" src="images/image6.png" width="80%" />
    </a>
  </div>
</p>

## RemoteApp

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image8.png">
      <img alt="!Description" src="images/image8.png" width="80%" />
    </a>
  </div>
</p>

Notice the RemoteApp program name - this is the name that needs to be provided in PAM such that for this example the PAM configuration would look like:

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image1.png">
      <img alt="!Description" src="images/image1.png" width="80%" />
    </a>
  </div>
</p>

Notice there is no extension like notepad.exe - just notepad - exactly as in the RemoteApp settings program name.

## Corner cases - NLA disabled / TLS security layer 

If NLA is disabled but TLS security layer was not such as for example using this configuration:

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" />
    </a>
  </div>
</p>

PAM needs to be configured to Security: TLS

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image4.png">
      <img alt="!Description" src="images/image4.png" width="80%" />
    </a>
  </div>
</p>

## Corner cases - NLA disabled / RDP security layer 

If both NLA and TLS security layers are disabled, such as in this configuration:

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" />
    </a>
  </div>
</p>

PAM needs to be set to Security: RDP

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image9.png">
      <img alt="!Description" src="images/image9.png" width="80%" />
    </a>
  </div>
</p>

Note that RemoteApp will not work on the RDP security layer! This is a limitation of Terminal Server not Excalibur.

## Troubleshooting

Terminal Server configuration UI does not always update system registry, also Terminal Server sometimes ignores configuration changes until a reboot. This can lead to situations where the system configuration UI shows that some configuration but the system is behaving completely differently.

To detect such situations open system registry and go to:

Path:
Computer\\HKEY\_LOCAL\_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\Terminal Server\\WinStations\\RDP-Tcp

Find the SecurityLayer Key, it will have one of the following values:

Key: SecurityLayer :   

0 - RDP

1 - Negotiate

2 - TLS

Terminal Server reads this value - whatever the system configuration UI is showing, this registry value will be used on the next start of the Terminal Server.

## Further materials

[Excalibur Administrator Dashboard Manual](../../gettting-started/excalibur-administrator-dashboard-manual/README.md)

[Excalibur PAM Manual](../../gettting-started/excalibur-pam-manual/README.md)

[Excalibur FAQ](../../faq/excalibur-faq/README.md)