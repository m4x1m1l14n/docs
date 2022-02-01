# Geofence setup

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

Excalibur allows to set Location / Geofence from where user can execute actions. To set a required location/geofence is necessary to have a rules in Set Geofence policy. Default policy has disabled rules for Set Geofence. 

Fore more information about Security policy please see : [Excalibur Security Policies Management](../../setup/excalibur-security-policies-management/README.md)

There are several types of geofence location providers
<table class="center">
<col width="20%">
<tr><th>Provider</th><th>Type / Scope</th><th>Description</th></tr>
<tr><td><b>Dashboard</b></td><td>Global, Home, Temporary</td><td>Location / Geofence are entered manually via specific <a href="#how-to-create-home-temporary-location">sections</a> in the Excalibur Dashboard</td></tr>
<tr><td><b>Excalibur Facade (AD)</b></td><td>Home</td><td>Facade keeps track of <a href="../excalibur-ad-facade-manual/#custom-ad-attributes">custom attributes</a> above each user and sends them via the existing communication channel with the Facade component to the server when they are changed, where they are processed</td></tr>
<tr><td><b>API</b></td><td>Global, Home, Temporary</td><td>REST API for Location / Geofence management</td></tr>
</table>

!!! note 
    Only one provider for a specific Type/Scope can be activated at a time!  

List of geofence types:

<table class="center">
<col width="20%">
<tr><th>Geofence</th><th>Description</th></tr>
<tr><td><b>Home</b></td><td>Every user may have 2 Home location which are setup in user's detail.</td></tr>
<tr><td><b>Temporary</b></td><td>Temporary location with date of expiration setup in user's detail.</td></tr> 
<tr><td><b>Geofence</b></td><td>Geofences which are setup in Geofences section.</td></tr>
<tr><td><b>Geofences group</b></td><td>Group of geofences created in Geofences section</td></tr>
</table>

!!! note
    Remember, Temporary location expires 23:59:59 by server time. If you will be logged from another time zone you must select another day. Home location has 60m radius, and it is not possible to change it.

<table class="center">
<col width="20%">
<tr><th>Role</th><th>Description</th></tr>
<tr><td><b>User</b></td><td>can create an own Home and Temporary location</td></tr>
<tr><td><b>Manager</b></td><td>can create an own Home and Temporary location, as well as his/her subordinates</td></tr>
<tr><td><b>Servicedesk, Auditor</b></td><td>Based on Security policy, they can create Geofences, and Home / Temporary locations for all users. </td></tr>
<tr><td><b>Administrator</b></td><td>Based on Security policy, Administrator can create Geofences, Geofences group, and Home / Temporary locations for all users.</td></tr>   
</table>

## Steps required to create location/geofence 

1.  Create policy with rules for Set geofence
2.  Assign policy to Usergroup
3.  Create required location/geofence

## Set geofence rules

<table class="center">
<col width="20%">
<tr><th>Geofence</th><th>Description</th></tr>
<tr><td><b>New geofence type</b></td><td>*Geofence, Home, Temporary, Office* - It defines which type of geofence user can create.
<tr><td><b>New Geofence scope</b></td><td>*All, Subordinates, Self* - It defines for who can user create geofence
<tr><td><b>Geofences</b></td><td>*Geofence, Geofence group, User* - It defines geofence fromwhere the Set Geofence action can be executed.
</table>

Fore more information about Security policy please see : [Excalibur Security Policies Management](../../setup/excalibur-security-policies-management/README.md)

## How to create Home / Temporary location

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image4.png">
      <img alt="!Description" src="images/image4.png" />
    </a>
    <a href="images/image04.png">
      <img alt="!Description" src="images/image04.png" />
    </a>
    <a href="images/image004.png">
      <img alt="!Description" src="images/image004.png" />
    </a>
     </div>
</p>

Locations tab contains the list of all User’s locations from where the User most probably will be logged into PC. User or Administrator may define different locations like Home or Temporary location. Locations may be used to create a Security policy for specific User to allow login only from Company’s Office premises, Home in case of a home office or Temporary location in case of a business trip. For Temporary location date until location will be valid might be specified. Locations can be added by clicking on the “+” button in the top right corner and dragging the circle around the map. If needed to edit or delete location, click on circle by right mouse button or click on selected location in list and select the desired action. For Home location can be changed position only and for Temporary location can be changed expiration date, radius and position. All changes of location have to be authorized with User’s / Administrator’s token by confirming push notification on token or by scanning the QR code.

!!! note
    Remember, Temporary location expires 23:59:59 by server time. If you will be logged from another time zone you must select another day. Home location has 60m radius, and it is not possible to change it.

:octicons-location-16: Edit location 

:octicons-pencil-16: Change date

:octicons-x-16: Remove location

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image0004.png">
      <img alt="!Description" src="images/image0004.png" />
    </a>
     </div>
</p>


## How to create Geofence

Geofences page serves to manage existing and create new geofences in Excalibur. In the top right corner, there’s a search of geofences based on their names, below it is  a list of all geofences. Selected geofence always appears on the map.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image18.png">
      <img alt="!Description" src="images/image18.png" />
    </a>
      </div>
</p>

:octicons-location-16: Edit location 

:octicons-pencil-16: Change date

:octicons-x-16: Remove location

It’s also possible to Edit, Rename and Remove existing geofences as needed. Editing means moving a selected geofence around the map by dragging it where it’s desired or scaling it by dragging the circle by its rim. Once done, click outside the geofence circle and confirm changes. All new settings of geofence may to be authorized by token /it depend by security policy/. Administrator authorizes this action by confirming push notification which is received on token or scans QR code with token.

It’s also possible to Edit, Rename and Remove existing geofences by right clicking on the geofence circle and select option.

By clicking on “+” plus button, a new geofence can be added to the current (desired) location.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image018.png">
      <img alt="!Description" src="images/image018.png" />
    </a>
      </div>
</p>

To create a new geofence, click on the desired location on the map and drag a mouse scale the circle. Once the circle covers a desired area, set a geofence name and click the “Create” button. New geofence will appear in the top right corner list of all geofences.

## How to create Geofencegroup

Go to section Groups: Geofences on the left menu. This page lists all Groups of geofences created in Excalibur. To add a new group, click the “+” button on the top of the Groups list. Under an individual selected group, adding and removing geofences from the group is available.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image22.png">
      <img alt="!Description" src="images/image22.png" />
    </a>
      <a href="images/image022.png">
      <img alt="!Description" src="images/image022.png" />
    </a>
      <a href="images/image0022.png">
      <img alt="!Description" src="images/image0022.png" />
    </a>
      <a href="images/image220.png">
      <img alt="!Description" src="images/image220.png" />
    </a>
      <a href="images/image2200.png">
      <img alt="!Description" src="images/image2200.png" />
    </a>
      </div>
</p>

Click on specific group to show group's details.

## Further materials

[Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)

[Excalibur User Manual](../../getting-started/excalibur-user-manual/README.md)

[Excalibur Roles Description](../../setup/excalibur-enterprise-roles-description/README.md)

[Excalibur FAQ](../../faq/excalibur-faq/README.md)
