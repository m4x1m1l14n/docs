# User manual

## Excalibur

Excalibur acts as security token for passwordless authentication using your mobile phone to verify authentication factors such as Location, PIN, Fingerprint, Face ID, etc.

To start using Excalibur you need to install Excalibur mobile phone application first. Please download it from [https://getexcalibur.com](https://getexcalibur.com) (in the footer) and proceed with [Registration](./#registration)

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image001.png">
      <img alt="!Description" src="images/image001.png" />
    </a>
  </div>
</p>

### Excalibur login screen

Excalibur login screen is simple User Interface whose core component is dynamically changing QR code.

From login screen you may:

1.  Login to your PC
2.  Self-Register into Excalibur
3.  Check Excalibur Server connection status
4.  Connect to networks or VPN adapters
5.  Switch language
6.  Switch keyboard settings
7.  Open built-in Help section for better User Experience

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image002.png">
      <img alt="!Description" src="images/image002.png" />
    </a>
  </div>
</p>

## Registration

Registration is a process of creating a unique link between the phone (identity) and Excalibur server (company). Setting authentication factors (such as PIN, biometric factors or location) is part of a registration process.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" width="30%" />
    </a>
  </div>
</p>

!!! success
    Registration is done by self-registration from a computer with Excalibur login screen or Dashboard registration form. 

!!! info
    **Multicompany**

    Excalibur allows to register more accounts in different companies /one account per company/ or company's environments /Test, production etc./. For each account the same PIN code is used. 

### Self-Registration from the PC Login screen

Prerequisities:

1.  Local / Domain account
2.  Password

Steps:

1.  Click “Register” on your computer’s Login screen (If there is only small QR code on your computer’s screen you can always click on it to maximize the Excalibur Login screen)
2.  Fill in your username, password and click “Register”
3.  Open Excalibur phone application and scan the QR code from computer’s screen
4.  Confirm registration on your phone by clicking “Ok”
5.  Continue to [Setting factors](./#setting-factors)

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image003.png">
      <img alt="!Description" src="images/image003.png" />
    </a>
  </div>
</p>

### Self-Registration from the dashboard

Prerequisities:

1.  Domain account
2.  Password

Steps:

1.  Type on browser <b>https://<span></span>yourdomain/register</b> to visit registration page
2.  Fill in your username in shape DOMAIN\username, password and click “Submit”
3.  Open Excalibur phone application and scan the QR code from computer’s screen
4.  Confirm registration on your phone by clicking “OK”
5.  Continue to [Setting factors](./#setting-factors)

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image06.png">
      <img alt="!Description" src="images/image06.png" />
    </a>
  </div>
</p>

### Setting factors

As a part of a registration, you are required to set your authentication factors. You will be asked to allow device location detection.

1.  Scan your fingerprint or provide Face ID (if available)
2.  Create your PIN code which will be used to confirm actions using Excalibur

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


## Login

Excalibur acts as a security token for passwordless authentication.

For logging in you just:

1.  Scan the Login QR with Excalibur mobile application
2.  Confirm by providing required authentication factors (PIN, fingerprint or Face ID)
3.  Computer should log you in automatically

Excalibur enables you to do multiple types of logins:

  1. Online Login
  2. OTP Login
  3. Login without Phone

**If there is only small QR code on your computer’s screen you can always click on it to maximize the Excalibur Login screen**

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image004.png">
      <img alt="!Description" src="images/image004.png" />
    </a>
  </div>
</p>


### Online Login

When both your computer and your phone are online Excalibur executes Online Login which after confirming authentication factors logs you in automatically

1. Scan the Login QR from the screen of your computer with Excalibur mobile phone application
2. Confirm by providing required authentication factors (PIN, Fingerprint, Face ID)
3. Computer should log you in automatically, if not:
    1. Continue to [Static Password](./#static-password), if Excalibur asks for your current password
    2. Continue to [Expired Password](./#expired-password), if your password is expired and Excalibur asks for a new password
    3. Continue to [OTP Login](./#otp-login) if Excalibur generates OTP code. When PC and Token are in the same network, the token tries to send data via SSDP protocol

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image001.png">
      <img alt="!Description" src="images/image001.png" />
    </a>
  </div>
</p>


#### Static password

During login Excalibur might ask you for your current User password. In
that case:

1.  Fill in your current User password
2.  Click the “Login” button
3.  Computer should log you in automatically

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image005.png">
      <img alt="!Description" src="images/image005.png" />
    </a>
  </div>
</p>


#### Expired password

When your password is expired due to your company’s password policy Excalibur might ask you for the new password. In that case:

1.  Fill in your current User password
2.  Fill in your new User password
3.  Confirm by clicking the “Change” button
4.  Computer should log you in automatically

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image006.png">
      <img alt="!Description" src="images/image006.png" />
    </a>
  </div>
</p>


### OTP Login

When your phone or your PC is offline, the Excalibur application might generate short OTP code with expiration instead of logging you in automatically. In that case:

1.  Retype the OTP code into OTP field of your computer’s screen
2.  Confirm by pressing “ENTER” key on your keyboard or click on confirmation button

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image007.png">
      <img alt="!Description" src="images/image007.png" />
    </a>
  </div>
</p>

!!! info
    Sometimes may happen that a token displays the same sessions with an online or lock indicator. It can indicate that sessions were not correctly processed. Excalibur automatically closes expired sessions after five days.

### Login without Phone

When you forget your phone you might still log into the computer using Excalibur

1.  Click on “Forgotten phone” button on your computer’s login screen
2.  Fill in your username, Excalibur PIN code and the reason why you can’t use Excalibur mobile phone application to log in
3.  Confirm by clicking the “Login” button
4.  Wait for the Administrator, Service Desk operator, peer or your superior to confirm the Login
5.  Based on user’s policy, verifiers have the option to select period on theirs tokens  during which the user can log without further verification. User just types username, PIN and the reason in this selected period.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image008.png">
      <img alt="!Description" src="images/image008.png" />
    </a>
  </div>
</p>


## Confirming action

When accessing services like VPN, SIP clients, or websites Excalibur might ask you for additional confirmation via notification:

1.  Verify the action that is being executed
2.  Confirm or cancel the action
3.  Provide required authentication factors (PIN, fingerprint or Face ID)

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

## Phone application 

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image009.png">
      <img alt="!Description" src="images/image009.png" width="30%" />
    </a>
  </div>
</p>

Excalibur application lets you log into computers and confirm actions without password just by using authentication factors

AApplication entry point is a map screen with the phone's current location and list of active sessions. In case of no active sessions, QR scanner is started automatically.

### Main Application Menu:

![](images/image16.png)History - detailed list of all authenticated sessions

![](images/image24.png)Scanner - scanner for all supported QRs (login, register, …)

![](images/image3.png)Settings - list of all registered companies (identities) with appropriate actions.

### Session termination (lock/logout)

Excalibur always shows you all your active sessions and enables you to lock / logout them even if you are away from the computer

For the lock/logout just:

1.  Choose the session from session list
2.  Click on <img align="center" src="images/image6.png" width="15px"> button
3.  Select “Lock” or “Logout”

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

For the unlock/logout just:

4.  Choose the session from session list
5.  Click on <img align="center" src="images/image6.png" width="15px"> button
6.  Select “Unlock” or “Logout”

!!! info
    Unlock option is only available at the location of last performed login. In case that User changed location, he / she has to scan the QR code again to be able to log in.

!!! info
    Offline unlock from the session is unable. When token is offline and user is trying to unlock PC from the session, the app asks to scan QR code.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image114.png">
      <img alt="!Description" src="images/image114.png" width="30%" />
    </a>
  </div>
</p>

!!! info
    Lock / Unlock option is not available on the PAM session. Session does not have a <img align="center" src="images/image6.png" width="15px"> button. To terminate PAM session, close the PAM tab on the browser.

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image115.png">
      <img alt="!Description" src="images/image115.png" width="30%" />
    </a>
  </div>
</p

<p>
</p>

### Sessions history

Excalibur lets you inspect your session history

1.  Click on the Session History button on the left side of bottom panel <img align="center" src="images/image16.png" width="24px%">
2.  Scroll through your session history or change the month
3.  Select specific session to see it on map and see session details

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="images/image07.png">
      <img alt="!Description" src="images/image07.png" width="30%" />
    </a>
  </div>
</p>

### Reset PIN

When you want to change your PIN code simply:

1.  Click on application settings :octicons-gear-16:
2.  Click on “Reset PIN”
3.  Confirm by providing required authentication factors (allow Location, PIN, fingerprint, Face ID)
4.  Enter your new PIN code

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

!!! warning
    In case of multiple accounts the Reset PIN for all accounts is needed. After first Reset PIN, the token asks you to Reset PIN for another account. Please provide the same PIN.  If another Reset PIN is cancelled, token informs you about unequal PIN code. 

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

### Show password

Excalibur application provides to display your password on your registered phone. This option can be enabled or disabled by company's security policies.

1.  Click on application settings :octicons-gear-16:
2.  Click on your company
3.  Click on your account
4.  Select “Show password”
5.  Provide authentication factors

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


### Home locations

To allow work from home scenarios it is possible to set home locations for login to PC Client or Dashboard. 
!!! info
    By default, Security policy does not allow Set location.

!!! info
    Since version 3.4.13, the token uses native maps from device.

Add Locations

1.  Click on application settings :octicons-gear-16:        
2.  Select “Home geofences”.
3.  Search your address using “Search address” bar, search result will be displayed on the map.
4.  Tap on selected place and confirm by “Add geofence”.
5.  Provide required factors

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

**Remove Locations**

1.  Navigate to “Home geofences”.
2.  Select the location which you want to delete and click on it.
3.  For confirm click on “Remove geofence”

!!! attention
    If a company's policy limits the number of defined Home geofences and the user tries to define more than allowed, a warning will be displayed.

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
    Provisioning of location /GPS/ have to be enabled to set Home location. If it is disabled then the app asks you to enable it. If you deny permission, the alert dialogue shows up.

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

### Report a problem

If you have any problem with Excalibur application, you have an option to send report with problem

1.  Click on application settings :octicons-gear-16: button
2.  Scroll screen
3.  Click on “Report a problem”
4.  Type  your email if you want to be contacted by developer
5.  Describe your problem and send a report with “Send” button at the right top.
6.  To send a report, "Usage & Diagnostics" has to be enabled.  If not, application asks you to allow it. 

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

### Usage & Diagnostics

If some error occurred, the application allows to send Token's logs to the vendor.

1.  Click on application settings :octicons-gear-16: button
2.  Click on "Usage & Diagnostics" and enable it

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

### App Theme

Since version 3.4.8, Excalibur application provides an option to set the theme of the Token. By default, the token has preseted theme by device mode (Light/Dark). If you wish to set different theme, select Light/Dark theme.

1.  Click on application settings :octicons-gear-16:
2.  Click on "App Theme".
3.  Select required theme.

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


### Run on background & Vibration

Excalibur application provides option to disable / enable Run on background and Vibrations. 

**Run on background**

1.  Click on application settings :octicons-gear-16:
2.  Click on “Background running” button
3.  Click on Disable

!!! info
    Since versions 3.4.8 these settings are disabled by default.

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

**Vibrations**

1.  Click on application settings :octicons-gear-16:
2.  Click on “Vibration” button

!!! info
    Run on background improves better app speed when launches. App doesn’t collect any data on background.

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

### Termination of App

To close application follow steps:

1.  Click on application settings :octicons-gear-16: and scroll down.
2.  Click on “Exit App” button.
3.  Confirm Exit.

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

### Detection of mock location

When Excalibur detects mock location the app shows an information dialogue on the main screen as well as on each action screen when factors are checked. 
Following functionalities are limited:

1.  Users can not see their own position on the map.
2.  Set Home location is blocked. 

!!! warning
    While you see this information dialogue, check your device please.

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

### Detection of rooted devices

When the device is rooted or its integrity is changed, the app shows an information dialogue. In this case the app restricts the map services such as set Home location from the Token, and user can not see its actual position on the map. Other functionalities are enabled.

!!! warning
    While you see this information dialogue, check your device please. Your data may be corrupted!!

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image113.png">
      <img alt="!Description" src="images/image113.png" width="30%" />
    </a>
    </div>
</p>

### About app

Since version 3.4.2 the app shows information about app and libraries of third parties which are used.

1.  Click on application settings :octicons-gear-16: and scroll down
2.  Click on “About App” button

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

## Verifying co-workers

When you need to verify your co-worker e.g. in case of PIN reset or login:

1.  Scan the QR code generated by your co-worker
2.  Verify his identity, executed action and click “Verify”
3.  Confirm by providing required authentication factors (PIN, fingerprint, Face ID) PIN verification was successful.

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
    ### Peer verification

    Peer verification is a special type of action when two peers confirm the action of their colleague and can be used for each action of Excalibur.

For more information about Peer verification, please see following documentation:

[User Dashboard Manual](../../getting-started/excalibur-user-dashboard-manual/#tokenless-authentication)

[Security Policy Management](../../setup/excalibur-security-policies-management/#tokenless-authentication)

[Roles Description](../../setup/excalibur-enterprise-roles-description/#peer)

<a class="lightGallery" data-iframe="true" href="https://www.youtube.com/embed/ZD5TvGnai5s" >Peer verification in Tokenless case</a>

## Help

### Tutorial

After successful first registration, the tutorial shows up. Tutorial provides a quick guide where to find Scanner to scan QR; how Lock/Unlock session; How to check Session history; Settings. Tutorial ends when all steps are done or by clicking on the X button. If the user closes the tutorial sooner then it ends, the tutorial shows up again after successful action and continues on.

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

### How to enable camera

App asks a permission to allow access to camera after first launch. It is necessary to allow it due ability to scan the registration or login QR. In case that you tismiss this permision, and you wish to enable camera, close application and launch it again. App will ask you to allow use the camera. Possibly you may allow camera in device settings.  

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

### How to enable provisioning of location

Provisioning of location serves to better experience with Excalibur /token shows your position on the map, policy may require specific location for action/. App asks you to enable provisioning of location during registration proccess /or another action/. If security policy requires to enable provisioning of location, allow it. While provisioning of location is denied and you to enable it, click on **Location services are required** button and allow permission. Possibly you may allow location in device settings.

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

### Learn more button

This button is shown on the scanner screen or on the screen when action is timeouted or blocked. By clicking on **Learn more** button, you can find an explanation about Login or why the action has not been successful and how to resolve a problem. If the problem still persists, please contact your administrator.

**Scanner**:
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

**Timeouted action**:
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

**Blocked action**:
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

### Unsuccessful offline login

For OTP login to the computer is necessary to execute the first online login. During this procedure, the table with OTP codes is generated. If the first online login was successful and the problem still persists, it may indicate a problem with network connection. If not, please contact your administrator. 

!!! attention
    **Offline login to the Excalibur Dashboard is impossible**. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image79.png">
      <img alt="!Description" src="images/image79.png" width="30%" />
    </a>
    </div>
</p>

### Corrupted registration

Company can have multiple Excalibur environments /DEVEL, INT, PRODUCTION etc./. For each environment is necessary to use a unique certificate. In case that company uses the same certificate for all environments, the Corrupted registration alert will shown on token after scanning of registration QR. If the token shows this alert, proceed with registration again. Data on your token were deleted. If a problem with registration persists, contact your administrator

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image96.png">
      <img alt="!Description" src="images/image96.png" width="30%" />
    </a>
    </div>
</p>

### Token update 

If a new version of Excalibur token is released, and you launch the token then you will be informed about a new update. To update an application, click on Update button, following you will be redirected to the store from where the token can be updated.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image81.png">
      <img alt="!Description" src="images/image81.png" width="30%" />
    </a>
    </div>
</p>

### Problem detected

This dialogue is shown while your attempts for action are unsuccessful. It may indicate a network connection problem. By clicking on the **Exit** button, the app will be killed. Then launch the app and try your attempt again.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image80.png">
      <img alt="!Description" src="images/image80.png" width="30%" />
    </a>
    </div>
</p>

### Biometry has been changed

When biometry on iOS device has been changed, Excalibur token detects it and asks a user to Reset PIN. Then biometry will be initialized. If initialization of biometry failed, it can indicate problem with security enclave on the device.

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

### Delete Account

Excalibur allows to delete account from the user's token. User can delete account on two places.

1.  In Settings - Touch long with finger on account, dialogue to delete account shows up.
2.  In User detail - Touch long with finger on account, dialogue to delete account shows up.

In both cases confirm action, and the account will be deleted.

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

### Password not shown

When password has been reseted, the token is unable to show password, until the insertion of new the password into Excalibur client as is described in [Static password](./#static-password) chapter. If you do not to know a new password, ask your administrator to provide a new password. 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image107.png">
      <img alt="!Description" src="images/image107.png" width="30%" />
    </a>
    </div>
</p>

### Unsuccessful login - Expired QR

When you see this error message:

1.  If you are trying to login to the Dashboard, refresh your webbrowser. 
2.  If you are trying to login to the Client, try to minimize/maximize client screen or restart your computer.

!!! attention
      If problem persists, contact your administrator.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image116.png">
      <img alt="!Description" src="images/image116.png" width="30%" />
    </a>
    </div>
</p>

### Security update

If the update includes the security update, then Excalibur Token will asks you to reset your factors (PIN and Biometry). 

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image117.png">
      <img alt="!Description" src="images/image117.png" width="30%" />
    </a>
    </div>
</p>

!!! Attention
    **The dialog will be displayed on devices where the Excalibur Token has initialized biometrics as a factor.**

## Further documentation

[Excalibur User Dashboard Manual](../../getting-started/excalibur-user-dashboard-manual/README.md)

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