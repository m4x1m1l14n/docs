# Excalibur vs. MS Authenticator Comparison

Multi-factor authentication (MFA) is a process where a user is prompted during a sign-in event for additional forms of identification. This prompt could be to enter a code on their smartphone or to provide a fingerprint scan. When you require a second form of authentication, security is increased as this additional factor isn't something that's easy for an attacker to obtain or duplicate.  

It is very difficult to compare two technologies that have different approaches to MFA. MS Authenticator (MSA) <b>is only used for account two-factor verification in the onboarding</b> (register or join devices) phase. For further logging into the Windows, the Hello system factors are then utilized, such as PIN, password, shape or finger biometrics. In contrast, the <b>Excalibur solution requires Excalibur Token-mediated factors for each logon to Windows.</b> Excalibur also extends the set of standard factors such as PIN, finger print, shape biometrics with precise geolocation, time window, IP address and other factors. In case of unavailable connectivity, <b>Excalibur system also allows logging in with OTP, which is not possible in case of MS Authenticator [^1]</b>, as well as it is not possible to log in to the system in case the user forgets the PIN and tries to login with a passwordless account.  

The following table lists other features of the Excalibur system compared to the capabilities of the MS Authenticator.


|                              | Excalibur (Token)    | MS Authenticator     |
| ---------------------------- | :------------------: | :------------------: |
| [Straightforward onboarding](/v3/getting-started/excalibur-user-manual/#self-registration-from-the-pc-login-screen)   | :material-checkbox-marked-circle-outline: | :material-circle-slice-4: |
| [Authenticate every logon](/v3/getting-started/excalibur-user-manual/#login) | :material-checkbox-marked-circle-outline: | :material-circle-outline: |
| [Active Directory integration](/v3/setup/excalibur-ad-facade-manual/#active-directory-facade-manual) | :material-checkbox-marked-circle-outline: | :material-checkbox-marked-circle-outline: |
| [PKI](/v3/whitepapers/excalibur-whitepaper/#excalibur-design) | :material-checkbox-marked-circle-outline: | :material-checkbox-marked-circle-outline:[^2] |
| [OTP / TOTP (Windows)](/v3/getting-started/excalibur-user-manual/#otp-login) | :material-checkbox-marked-circle-outline: | :material-circle-outline: |
| [Lock/Logout Session](/v3/getting-started/excalibur-user-manual/#session-termination-locklogout)                 | :material-checkbox-marked-circle-outline: | :material-circle-outline: |
| [Session history](/v3/getting-started/excalibur-user-manual/#sessions-history) | :material-checkbox-marked-circle-outline: | :material-circle-outline:[^3]|
| [Geofence](/v3/getting-started/excalibur-user-manual/#home-locations) | :material-checkbox-marked-circle-outline: | :material-circle-outline: |
| [Verifying co-workers](/v3/getting-started/excalibur-user-manual/#verifying-co-workers) |:material-checkbox-marked-circle-outline: | :material-circle-outline: |
| [Cryptographically signed auditability of every action](/v3/whitepapers/excalibur-whitepaper/#cryptographic-operations) | :material-checkbox-marked-circle-outline: | :material-circle-outline: |


[^1]: OTP, TOPT capability is not available for Windows logon
[^2]: [https://docs.microsoft.com/en-us/windows/security/identity-protection/hello-for-business/hello-overview#comparing-key-based-and-certificate-based-authentication](https://docs.microsoft.com/en-us/windows/security/identity-protection/hello-for-business/hello-overview#comparing-key-based-and-certificate-based-authentication)
[^3]: MS Authenticator displays Windows Sign In history only when registering a device, normal user logins do not.

The following procedure demonstrates the obscure process of registering an account into MS Authenticator and Windows 10. Azure Active Directory Premium P2 Subscription was used as Identity and Access Management (IAM). Setting up such an environment is beyond the scope of this document. 

<button onClick='toggleDiv("setup-token")' class="md-button">Setup Token (Authenticator app)</button>
<div id="setup-token" style="display: none;">
		<table>
		<col width="50%">
		<tr>
			<td>
			Login to <a href="https://myaccount.microsoft.com">https://myaccount.microsoft.com</a>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/1.png">
					<img alt="!Description" src="images/1.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			If MFA on your account is enabled, you need to validate it by the next factor. Since MS Authenticator is not yet active, you have to authenticate by SMS <br>
		Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/2.png">
					<img alt="!Description" src="images/2.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Enter phone number to validate your identity.<br>
		Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/3.png">
					<img alt="!Description" src="images/3.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Retype code from SMS.<br>
		Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/4.png">
					<img alt="!Description" src="images/4.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			If everything went ok, you should see a similar screen.<br>
		Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/5.png">
					<img alt="!Description" src="images/5.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Create application password. Type app name. This step is optional, and depends on the setup of organization policy.<br>
		Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/6.png">
					<img alt="!Description" src="images/6.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/7.png">
					<img alt="!Description" src="images/7.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Now you have successfully set up security info.<br>
		Click <b>Done</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/8.png">
					<img alt="!Description" src="images/8.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Now add a new Authentication method.<br>
		Click <d>Add method<b> and select <b>Authentication app<b> from dropdown menu.
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/9.png">
					<img alt="!Description" src="images/9.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Install <b>Microsoft Authenticator</b> app on your phone <a href="https://aka.ms/getMicrosoftAuthenticator">https://aka.ms/getMicrosoftAuthenticator</a><br>
		Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/10.png">
					<img alt="!Description" src="images/10.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/11.png">
					<img alt="!Description" src="images/11.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/12.png">
					<img alt="!Description" src="images/12.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Now open the <b>MS Authenticator</b> app on your phone, add a new account and select <b>Work or school account</b>.<br>
		Tap <b>Scan QR code</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/13a.png">
					<img alt="!Description" src="images/13a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Scan QR code from screen.
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/14a.png">
					<img alt="!Description" src="images/14a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			A dialogue appears, waiting for confirmation on your phone.
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/15.png">
					<img alt="!Description" src="images/15.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Approve sign-in.<br>
		Tap <b>Approve</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/16a.png">
					<img alt="!Description" src="images/16a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			If you approved, then this dialog appears.<br>
		Click <b>Next</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/17.png">
					<img alt="!Description" src="images/17.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			In the list of accounts open the details of the account you just added, you should see a similar screen.<br>
		Tap <b>Enable phone sign-in</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/18a.png">
					<img alt="!Description" src="images/18a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			On the next screen<br>
		Tap <b>Continue<b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/19a.png">
					<img alt="!Description" src="images/19a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Enter your account password.<br>
		Tap <b>Sign in</b> 
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/20a.png">
					<img alt="!Description" src="images/20a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Select method for identity verification.<br>
		Tap <b>Approve a request on my Microsoft Authenticator app</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/21a.png">
					<img alt="!Description" src="images/21a.png" width="50%" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			On next screen<br>
		Tap <b>Approve</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/22a.png">
					<img alt="!Description" src="images/22a.png" width="45%" />
				</a>
				<a href="images/23a.png">
					<img alt="!Description" src="images/23a.png" width="45%" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Final step of the MS Authenticator setup is registration of your device.<br>
		Tap <b>Register</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/24a.png">
					<img alt="!Description" src="images/24a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			After successful registration you will see the following screen which will automatically switch to the account detail after a while
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/25a.png">
					<img alt="!Description" src="images/25a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Now is your MS Authenticator set up, and you can see <b>Passwordless sign-in enabled</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/26a.png">
					<img alt="!Description" src="images/26a.png" width="50%"/>
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			In <b>Security info</b> you can see all authentication methods are set up.
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/27.png">
					<img alt="!Description" src="images/27.png" />
				</a>
			</div>
			</td>
		</tr>
		<tr>
			<td>
			Change default sign-in method to <b>Microsoft Authenticator</b>
			</td>
			<td>
			<div class="lightgallery" style="text-align:center;">
				<a href="images/28.png">
					<img alt="!Description" src="images/28.png" />
				</a>
			</div>
			</td>
		</tr>
		</table>
</div>

<button onClick='toggleDiv("setup-client")' class="md-button">Setup client device (Windows 10 PC)</button>
<div id="setup-client" style="display: none;">
<table>
<col width="50%">
<tr>
  <td>
	Now login to PC as <b>Administrator</b>, go to <b>Settings → Accounts → Access work or school</b> and click <b>➕</b><br>
On dialog select <b>Join this device to Azure Active Directory</b> 
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/29.png">
      <img alt="!Description" src="images/29.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Sign in with your AD account.<br>
Click <b>Next</b>
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/30.png">
      <img alt="!Description" src="images/30.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Dialog appears with a random number which you need to enter on the phone.
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/31.png">
      <img alt="!Description" src="images/31.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Retype random number from dialog on PC screen.<br>
Tap <b>Yes</b>
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/32a.png">
      <img alt="!Description" src="images/32a.png" width="50%"/>
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Connect the device to your organization AD.<br>
Click <b>Join</b>
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/33.png">
      <img alt="!Description" src="images/33.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	If everything went ok, you should see a similar screen.<br>
Click <b>Done</b>
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/34.png">
      <img alt="!Description" src="images/34.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	In the list of connected accounts you can see something like this.
Now you can logout from Administrator account or switch account.
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/35.png">
      <img alt="!Description" src="images/35.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Try login with your AD account
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/36.png">
      <img alt="!Description" src="images/36.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Windows Hello informs you that your organisation requires the setting of other factors, such as Face biometrics, PIN or Fingerprint
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/37.png">
      <img alt="!Description" src="images/37.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Dialog appears, which needs to be approved on the phone.
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/38.png">
      <img alt="!Description" src="images/38.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	On the phone<br>
Tap <b>Approve</b>
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/39a.png">
      <img alt="!Description" src="images/39a.png" width="50%"/>
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Set up PIN or other factors.<br>
Click <b>OK</b>
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/40.png">
      <img alt="!Description" src="images/40.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	If everything went ok, you should see a similar screen.<br>
Click <b>OK</b>
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/41.png">
      <img alt="!Description" src="images/41.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	Now your device is set up for passwordless login. Try login with <b>PIN</b>
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/42.png">
      <img alt="!Description" src="images/42.png" />
    </a>
   </div>
	</td>
</tr>
<tr>
  <td>
	If you forget the <b>PIN</b> you can reset it, but this operation is available only if the device <b>has connectivity!</b><br><br>
If the device does not have connectivity it is <b>not possible</b> to log in with <b>OTP</b>.
	</td>
	<td>
	 <div class="lightgallery" style="text-align:center;">
    <a href="images/43.png">
      <img alt="!Description" src="images/43.png" />
    </a>
   </div>
	</td>
</tr>
</table>
</div>

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">
<style>
  .md-typeset__scrollwrap { text-align: center; }
  td { 	text-align: center; }
</style>
<script>
function toggleDiv(div) {
  var x = document.getElementById(div);
  if (x.style.display === "none") {
    x.style.display = "block";
  } else {
    x.style.display = "none";
  }
}
</script>