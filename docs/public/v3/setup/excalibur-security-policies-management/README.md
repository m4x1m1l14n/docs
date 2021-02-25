# Security Policies Management

<style>
table {
  border-color: #ddd;
  width:  75%;
  font-size:  .64rem;
  margin-left: auto; 
  margin-right: auto;
  box-shadow: 0 0.2rem 0.5rem rgb(0 0 0 / 5%), 0 0 0.05rem rgb(0 0 0 / 10%);
  }

table.center {
  margin-left: auto; 
  margin-right: auto;
}

th { 
  background-color: #757575;
  color: white;}

th, td {
  padding: 8px;
  text-align: left;
  border-bottom: 1px solid #ddd;
}

tr:hover {background-color:#f5f5f5;}
</style>

## Policies and Factors

Policy is a set of rules specified for an action performed by Excalibur User which needs to be fulfilled to allow the action. Policy can specify which factors need to be provided by the user, allows the action to be performed just on some subset of clients, inside specified set of geofences, and / or at the right time and day of the week.


Policies can contain any of the following rules and their combinations:

1.  **Factors**
    1.  Fingerprint
    2.  PIN
2.  **Geofences** - subset of geofences where user must be physically located to perform the action
3.  **Clients** - subset of clients on which the action is allowed to be performed
4.  **Time of day**
5.  **Day of week**
6.  **IP address of the client**
7.  **IP address for the token**
8.  **Additional verification by Manager / Peer / Service Desk / Administrator**
9.  **New geofence scope**
10. **New geofence type**

By default, Excalibur has predefined a Default policy which is assigned to each registered user.

Required steps to assign policy:

1.  **Create policy** - Described in this document

2.  **Greate a User group with users** - Desribed in [Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)

3.  **Assign policy to User group** - Described in this document

##  Security Policies Management

Administrator may view, add or edit existing Security policies from Excalibur Dashboard. Policies with Excalibur can be widely adjusted to assure the highest possible level of security with the best user experience for its users.  For more information about Excalibur dashboard please refer to Excalibur Dashboard Administrator Manual.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image7.png">
      <img alt="!Description" src="images/image7.png" />
    </a>
     </div>
</p>

Security policies section contains the list of all Excalibur Security policies in a company. Policies are listed by their names and by clicking on an individual policy detailed information shows up.

!!! warning
    **!!! Please be aware of manipulating by Security policies in Excalibur Dashboard. Any issues with Security policies may cause harm or possible security threats in your company !!!**

##  Sections Summary

<table class="center">
<tr><th>Section</th><th>Description</th></tr>
<tr><td>Roles</td><td>List of all roles from the company's Active Directory.</td></tr>
<tr><td>Security policies</td><td>Page to view, edit, add or remove individual policies.</td></tr>
<tr><td>Incidents</td><td>Lists of all registered incidents in Excalibur.</td></tr>
<tr><td>Verifications</td><td>List of all verifications that happened or are currently happening in Excalibur.</td></tr>
<tr><td>Geofences</td><td>Page which serves to manage existing and create new geofences in Excalibur.</td></tr>
<tr><td>Audit</td><td>Page with changes which have occured. Audit is divided to Roles, Policies, PAM, Group users, Group computers, Group geofences, Geofences, Locations and Components.</td></tr>
</table>

###  Removing existing Security policy

Administrator may remove any existing Security policy from the list of all policies. By hovering the mouse over policy x button will appear. Administrator is asked by clicking on the button to delete the selected policy.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image20.png">
      <img alt="!Description" src="images/image20.png" />
    </a>
     </div>
</p>

###  Adding new Security policy

Administrator may create new Security policy by clicking on the + button located at the top of the policies list. A new window with policy settings shows up.  

Firstly, there is a need to fill Policy name which will be distinguished from others policies in a company. Once it is done Administrator can start with setting of desired policy by clicking on the + button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image6.png">
      <img alt="!Description" src="images/image6.png" />
    </a>
     </div>
</p>

Administrator can set different rules for Authentication, Authorization, Verification, Registration, Factor reset, Tokenless Authentication, Show Password or Set geofence. In case that any action doesn’t have a set of rules, then action is directed by default policy which is predefined by Excalibur. For more information about these Actions refer to [Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)

####  Authentication


<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image24.png">
      <img alt="!Description" src="images/image24.png" />
    </a>
     </div>
</p>

When setting rules for new **Authentication** policy Administrator may set:

<table class="center">
<tr><th>Factor</th><th>Option / Description</th></tr>
<tr><td>Factors</td><td><li>PIN code</li><li>Phone Biometry</li></td></tr>
<tr><td>Geofence - Location where user have to be located.</td><td><li>Any Geofence - Select specific geofence created in Geofences section</li><li>Geofence Group - Select a group of geofences</li><li>User location - Home, Temporary</li></td></tr>
<tr><td>Day</td><td>Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday</td></tr>
<tr><td>Time</td><td>Select time interval </td></tr>
<tr><td>Phone connection</td><td><li>Phone IP - Set IP Range</li><li>Phone status - Online / Offline</td></tr>
<tr><td>Computer connection</td><td><li>Computer IP - Set IP Range</li><li>Computer status - Online / Offline</li></td></tr>
<tr><td>Computer Group</td><td>Select computer group where user can make action</td></tr>
<tr><td>Verification</td><td><li>Service desk</li><li>Administrator</li><li>Manager</li><li>Person who manage subordinates</li><li>Peer /If this option is set up, the verification must be done by two people who are on the same level of company privileges./</li></td></tr>
</table>

By clicking on the **OR** button below the set of rules and Administrator may add a new set of rules if needed. By clicking on the **x** button, administrator may delete the existing set of rules.

####  Authorization

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image19.png">
      <img alt="!Description" src="images/image19.png" />
    </a>
     </div>
</p>

When setting rules for new **Authorization** policy Administrator may set:

<table class="center">
<tr><th>Factor</th><th>Option / Description</th></tr>
<tr><td>Factors</td><td><li>PIN code</li><li>Phone Biometry</li></td></tr>
<tr><td>Geofence - Location where user have to be located.</td><td><li>Any Geofence - Select specific geofence created in Geofences section</li><li>Geofence Group - Select a group of geofences</li><li>User location - Home, Temporary</li></td></tr>
<tr><td>Day</td><td>Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday</td></tr>
<tr><td>Time</td><td>Select time interval </td></tr>
<tr><td>Phone IP</td><td>Set IP Range</td></tr>
<tr><td>Verification</td><td><li>Service desk</li><li>Administrator</li><li>Manager</li><li>Person who manage subordinates</li><li>Peer /If this option is set up, the verification must be done by two people who are on the same level of company privileges./</li></td></tr>
</table>

By clicking on the **OR** button below the set of rules and Administrator may add a new set of rules if needed. By clicking on the **x** button, administrator may delete the existing set of rules.

####  Verification

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image26.png">
      <img alt="!Description" src="images/image26.png" />
    </a>
     </div>
</p>

When setting rules for new **Verification** policy Administrator may set:

<table class="center">
<tr><th>Factor</th><th>Option / Description</th></tr>
<tr><td>Factors</td><td><li>PIN code</li><li>Phone Biometry</li></td></tr>
<tr><td>Geofence - Location where user have to be located.</td><td><li>Any Geofence - Select specific geofence created in Geofences section</li><li>Geofence Group - Select a group of geofences</li><li>User location - Home, Temporary</li></td></tr>
<tr><td>Day</td><td>Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday</td></tr>
<tr><td>Time</td><td>Select time interval </td></tr>
<tr><td>Phone IP</td><td>Set IP Range</td></tr>
<tr><td>User group</td><td>Select User group for wich verification will be applied</td></tr>
<tr><td>Verification</td><td><li>Service desk</li><li>Administrator</li><li>Manager</li><li>Person who manage subordinates</li><li>Peer /If this option is set up, the verification must be done by two people who are on the same level of company privileges./</li></td></tr>
</table>

By clicking on the **OR** button below the set of rules and Administrator may add a new set of rules if needed. By clicking on the **x** button, administrator may delete the existing set of rules.

####  Registration

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image16.png">
      <img alt="!Description" src="images/image16.png" />
    </a>
     </div>
</p>

Factors on **Registration** policy are predefined and is not possible to change them. When setting rules for new Registration policy Administrator may set:

<table class="center">
<tr><th>Factor</th><th>Option / Description</th></tr>
<tr><td>Factors</td><td><li>PIN code</li><li>Phone Biometry</li></td></tr>
<tr><td>Geofence - Location where user have to be located.</td><td><li>Any Geofence - Select specific geofence created in Geofences section</li><li>Geofence Group - Select a group of geofences</li><li>User location - Home, Temporary</li></td></tr>
<tr><td>Day</td><td>Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday</td></tr>
<tr><td>Time</td><td>Select time interval </td></tr>
<tr><td>Phone IP</td><td>Set IP Range</td></tr>
<tr><td>Verification</td><td><li>Service desk</li><li>Administrator</li><li>Manager</li><li>Person who manage subordinates</li><li>Peer /If this option is set up, the verification must be done by two people who are on the same level of company privileges./</li></td></tr>
</table>

By clicking on the **OR** button below the set of rules and Administrator may add a new set of rules if needed. By clicking on the **x** button, administrator may delete the existing set of rules.

####  Factor Reset

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image14.png">
      <img alt="!Description" src="images/image14.png" />
    </a>
     </div>
</p>

When setting rules for new **Factor Reset policy** Administrator may set:

<table class="center">
<tr><th>Factor</th><th>Option / Description</th></tr>
<tr><td>Factors</td><td><li>PIN code</li><li>Phone Biometry</li></td></tr>
<tr><td>Geofence - Location where user have to be located.</td><td><li>Any Geofence - Select specific geofence created in Geofences section</li><li>Geofence Group - Select a group of geofences</li><li>User location - Home, Temporary</li></td></tr>
<tr><td>Day</td><td>Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday</td></tr>
<tr><td>Time</td><td>Select time interval </td></tr>
<tr><td>Phone IP</td><td>Set IP Range</td></tr>
<tr><td>Verification</td><td><li>Service desk</li><li>Administrator</li><li>Manager</li><li>Person who manage subordinates</li><li>Peer /If this option is set up, the verification must be done by two people who are on the same level of company privileges./</li></td></tr>
</table>

By clicking on the **OR** button below the set of rules and Administrator may add a new set of rules if needed. By clicking on the **x** button, administrator may delete the existing set of rules.

####  Tokenless Authentication

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image22.png">
      <img alt="!Description" src="images/image22.png" />
    </a>
     </div>
</p>

When setting rules for new **Tokenless Authentication** policy Administrator may set:

<table class="center">
<tr><th>Factor</th><th>Option / Description</th></tr>
<tr><td>Day</td><td>Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday</td></tr>
<tr><td>Time</td><td>Select time interval </td></tr>
<tr><td>Duration</td><td><li>Day<li>8 hours<li>Hour</td></tr>
<tr><td>Verification</td><td><li>Service desk</li><li>Administrator</li><li>Manager</li><li>Person who manage subordinates</li><li>Peer /If this option is set up, the verification must be done by two people who are on the same level of company privileges./</li></td></tr>
<tr><td>Computer  group</td><td>Select Computer group for wich action will be applied</td></tr>
<tr><td>Computer IP</td><td>Set IP Range</td></tr>
</table>

By clicking on the **OR** button below the set of rules and Administrator may add a new set of rules if needed. By clicking on the **x** button, administrator may delete the existing set of rules.

!!! info
    **Duration**

    Based on the user's policy, verifiers have the option to select a time interval on theirs tokens during which the user can login without further verification on a particular computer. For further tokenless login on this computer, User must type username, PIN and give the reason.

    **For instance:**

    Let’s say that User’s tokenless duration is set up to 8 hours. If user clicks on Tokenless button and types username, PIN and reason, verification QR code on CPUI screen will be shown. Verifier scans this QR and provides authentication factors and select duration to one hour on token. Now, User can make further Tokenless logins without verification on this computer. In this time interval, user will type username, PIN and the reason only.

In case that login is verified by peers, the duration is set by peer who sets duration as the second in order.

####  Show Password

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image11.png">
      <img alt="!Description" src="images/image11.png" />
    </a>
     </div>
</p>

When setting rules for new **Show Password** policy Administrator may set:

<table class="center">
<tr><th>Factor</th><th>Option / Description</th></tr>
<tr><td>Factors</td><td><li>PIN code</li><li>Phone Biometry</li></td></tr>
<tr><td>Geofence - Location where user have to be located.</td><td><li>Any Geofence - Select specific geofence created in Geofences section</li><li>Geofence Group - Select a group of geofences</li><li>User location - Home, Temporary</li></td></tr>
<tr><td>Day</td><td>Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday</td></tr>
<tr><td>Time</td><td>Select time interval </td></tr>
<tr><td>Phone IP</td><td>Set IP Range</td></tr>
<tr><td>Verification</td><td><li>Service desk</li><li>Administrator</li><li>Manager</li><li>Person who manage subordinates</li><li>Peer /If this option is set up, the verification must be done by two people who are on the same level of company privileges./</li></td></tr>
</table>

By clicking on the **OR** button below the set of rules and Administrator may add a new set of rules if needed. By clicking on the **x** button, administrator may delete the existing set of rules.

####  Set geofence

Set geofence’s policy provides options to set rules to set new geofence or location. Each user who uses Excalibur has an option to set its own home or temporary location by token or dashboard. Administrator can create geofences and GeofencesGroup.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image13.png">
      <img alt="!Description" src="images/image13.png" />
    </a>
     </div>
</p>

When setting rules for new **Set geofence** policy Administrator may set:

<table class="center">
<tr><th>Factor</th><th>Option / Description</th></tr>
<tr><td>New geofence type - Type of geofence which user can create</td><td><li>Geofence<li>Office<li>Home<li>Temporary</td></tr>
<tr><td>New geofence scope - Defines range of users for who can user create a geofence.</td><td><li>All - User can set location for all users in their Location tabs in Dashboard.<li>Subordinates - User can set location only for subordinates in Dashboard. /If Manager want to set home location for subordinate, Manager will click on selected subordinate and set home location in subordinate's Location tab/<li>Self - User can set location only for own account in Dashboard. /If User want to set home location, User will set home location in Location tab/</td></tr>
<tr><td>Factors</td><td><li>PIN code</li><li>Phone Biometry</li></td></tr>
<tr><td>Geofence - Location where user have to be located.</td><td><li>Any Geofence - Select specific geofence created in Geofences section</li><li>Geofence Group - Select a group of geofences</li><li>User location - Home, Temporary</li></td></tr>
<tr><td>Day</td><td>Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday</td></tr>
<tr><td>Time</td><td>Select time interval </td></tr>
<tr><td>Phone IP</td><td>Set IP Range</td></tr>
<tr><td>Verification</td><td><li>Service desk</li><li>Administrator</li><li>Manager</li><li>Person who manage subordinates</li><li>Peer /If this option is set up, the verification must be done by two people who are on the same level of company privileges./</li></td></tr>
</table>


By clicking on the **OR** button below the set of rules and Administrator may add a new set of rules if needed. By clicking on the **x** button, administrator may delete the existing set of rules.

Once done with creating a new Security policy click on the **Save** button, a policy will appear in a list of existing policies. By clicking on policy detailed information will show up together with a list of all **Users Groups** using that policy.

###  How to create copy of policy

The simplest way how to create policies with the same settings is to create a copy of the policy. Excalibur dashboard provides the option to create a copy of policy if it is needed. If you want to make a copy of the policy, hover with mouse cursor over selected policy and click on ![](images/image17.png)  button. Set the new name of policy and save it.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image21.png">
      <img alt="!Description" src="images/image21.png" />
    </a>
     </div>
</p>

###  How to edit Security policy 

![](images/image18.png)

Administrator can edit existing policy or add a new set of rules if needed. By clicking on desired policy, the window with detailed information will appear. There is the edit button located in the top right corner of the window.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image3.png">
      <img alt="!Description" src="images/image3.png" />
    </a>
     </div>
</p>

####  How to add a new set of rules

Let's say that the Administrator wants to add a new set of rules for Authentication Action.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image23.png">
      <img alt="!Description" src="images/image23.png" />
    </a>
     </div>
</p>

Choose the desired tab from the list of available Actions, click on the OR button and set new rules for Security policy. Once done confirm new rules by saving the policy.    

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image15.png">
      <img alt="!Description" src="images/image15.png" />
    </a>
     </div>
</p>

####  How to delete set of rules

On the other hand, Administrator may also delete existing sets of rules by clicking on the x button in the top right corner.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image8.png">
      <img alt="!Description" src="images/image8.png" />
    </a>
     </div>
</p>

####  How to disable set of rules 

Excalibur has an option to disable any action when it is needed. For instance: When a company wants to forbid access for action Show password. Select desired action tab in selected policy to disable action. Check Disable field and save changes  

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" />
    </a>
     </div>
</p>

###  Security policy history 

Administrator may also review all changes of policy from the History tab. All administrators can see there a name of the person who made a change, timestamp and changes of rules.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image27.png">
      <img alt="!Description" src="images/image27.png" />
    </a>
     </div>
</p>

###  How to add a Group of Users to Security policy

After setting a Security policy, Administrator may assign the policy to a group of Excalibur Users. Select the policy and click on + button in the top right corner.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image9.png">
      <img alt="!Description" src="images/image9.png" />
    </a>
     </div>
</p>

Administrator may also see a list of already assigned groups and if needed, administrator can also remove a group from the list by clicking on **-** button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image2.png">
      <img alt="!Description" src="images/image2.png" />
    </a>
     </div>
</p>

Administrator may assign a group of users and also to select multiple groups at the same time. To confirm selection, click on the Add button.

Groups are managed in the “Groups section” and for more information please read Excalibur Dashboard Administrator Manual.

## Further materials

[Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)

[Excalibur Roles Description](../../setup/excalibur-enterprise-roles-description/README.md)