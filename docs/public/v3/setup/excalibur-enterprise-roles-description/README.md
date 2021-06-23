# Excalibur Enterprise Roles Description

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Introduction

This document describes roles in Excalibur Enterprise and relations between them. User and Manager roles are set up by Active Directory and Administrator, Auditor and Service Desk are set up by Excalibur Dashboard.

Despite multiple User roles a User might have, everyone is logged into the Dashboard under the User role by default. Regular User only sees his / hers own Actions and Sessions. A deployed Excalibur instance always has at least one User with the Administrator role assigned.

In Dashboard User Interface (UI) in the top left corner, there is a drop-down menu to choose among different User Roles assigned to the User. Each Role implies its own range of capabilities available in the Dashboard.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image7.png">
      <img alt="!Description" src="images/image7.png" />
    </a>
      </div>
</p>

Roles in Excalibur are created in two ways. The first is setting from Active Directory (AD) where the user is defined with his/her level on the company's hierarchy. By default, each account created in the Active Directory has a user role in the Excalibur. Manager role and relation between peers are defined too. Second way is to assign the roles for users in the Excalibur dashboard such as Administrator, Service desk and Auditor. In case that User, Manager, Auditor or Service role are combined with Administrator role, then they are able to edit fields in non-admin role page, or are redirected to Administrator role page.

## How to assign a Manager role in Active Directory

1.  Login to your AD server
2.  Open Server Manager and select Tools \> Active Directory Administrative Center
3.  Select user from the list and open user details
4.  Add a manager role by selecting other user account
 

1.  If you want to assign a manager for this user, click on the Edit button on Organization tab part Manager. Fill the name of the manager and confirm it.

If users have the same manager, then users are peers.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image4.png">
      <img alt="!Description" src="images/image4.png" />
    </a>
      <a href="images/image3.png">
      <img alt="!Description" src="images/image3.png" />
    </a>
      </div>
</p>

2.  If you want to assign subordinates to manager, click on the Add button next to Direct reports and fill name of subordinates and save it

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image8.png">
      <img alt="!Description" src="images/image8.png" />
    </a>
      </div>
</p>

## How to assign role in Excalibur Dashboard

Only Excalibur Administrator can assign the role in Excalibur Dashboard. The procedure how to assign the role for user is following:

1.  Firstly, User have to be assigned to the User group. Procedure how to assign a user to group is described in [Excalibur Administrators Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)
2.  Go to Security section and click on Roles
3.  Select role which you want assign for User group
4.  By clicking on + or - button on the right side you can add or remove user groups from / to list.
5.  Select the group from the list and confirm by the Add or Remove button.

<p>
  <div class="lightgallery" style="text-align:center;">
      <a href="images/image6.png">
      <img alt="!Description" src="images/image6.png" />
    </a>
      <a href="images/image5.png">
      <img alt="!Description" src="images/image5.png" />
    </a>
      <a href="images/image2.png">
      <img alt="!Description" src="images/image2.png" />
    </a>
  </div>
</p>

## Roles description

### User 

By default, each account which is created in Active Directory has a user role. User is a person, an end-user who uses Excalibur to Authenticate and Authorize against Company’s Client(s) and integrations, utilizing his/hers personal Token, and if available on a given Client, manage his/hers sessions. User might also Verify his/hers colleagues (if allowed and required), Reset his/hers own authentication factors, as well as expired password on a Client (if applicable). Every user can also log into the Dashboard, where a regular User only sees his/hers own Actions and Sessions. Detailed description for User Dashboard interface is in Excalibur User’s Dashboard Manual document.

#### User: Section Summary

**Overview**

<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Own Overview</td><td> Contains user’s Sessions, Actions, Incidents, Tokens, Computers, Accounts, Policies, Groups, Roles and Subordinates organized in tabs.</td></tr>
  <tr><td>Actions</td><td> List of all Actions took by a user, such as Authentication, Authorization, Verification, Registration, Factor reset and Tokenless Authentication.</td></tr>
  <tr><td>Sessions</td><td>List of all Logged, Active, and Manual sessions, as well as their History.</td></tr>
  <tr><td>PAM</td><td>List of PAM resources which are assigned to user</td></tr>
</table>

### Manager

Manager is a person who uses Excalibur to Authenticate and Authorize against Company’s Client(s) and integrations, utilizing his/hers personal Token, and if available on a given Client, manage his/hers sessions. Manager might also Verify his/hers colleagues or subordinates (if allowed and required), Reset his/hers own authentication factors, as well as expired password on a Client (if applicable). Every manager can also log into the Dashboard, where a regular Manager can see his/hers own Actions and Sessions. Manager can see and manage settings of his/her subordinates who are managed by him/her. Manager role is set up in the Active Directory by adding subordinates to User account.

#### Manager: Sections summary

**Overview**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Overview </td><td> Page with statistics tabs which provide information about Actions, Devices, Sessions and incidents. They can be shown by date interval.</td></tr>
  <tr><td>Users</td><td> List of all subordinates who are assigned to manager. Manager sees name of geofence fromwhere is user logged.</td></tr>
  <tr><td>Timeline</td><td> Summary view of subordinates activity during a given day.</td></tr>
  <tr><td>Actions</td><td> List of all actions took by subordinates.</td></tr>
  <tr><td>Sessions</td><td> List of all managers and subordinates logged, active, and manual sessions, as well as their history.</td></tr>
  <tr><td>Computers</td><td> List of all computers at manager group, with their names, Excalibur version, OS and current status information.</td></tr>
  <tr><td>PAM</td><td> List of PAM resources which are assigned to user</td></tr>
</table>

**Security**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Incidents</td><td> Lists of all registered incidents by manager group in Excalibur.</td></tr>
  <tr><td>Verifications</td><td> List of all verifications that happened or are currently happening at manager group in Excalibur.</td></tr>
</table>

**Status**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Versions</td><td> List of all Operating System (OS) versions, Statuses and Excalibur versions (version of a respective component) of every device in manager group, as well as a summary of all versions currently used.</td></tr>
  <tr><td>Errors</td><td> Lists of all errors that happened in the manager group under every component.</td></tr>
</table>

### Administrator

Administrator is a person in the company who has access to all settings at Excalibur Dashboard and who is responsible for the administration of Excalibur system. Administrator can manage all settings in the Excalibur Dashboard. Detailed description for Administrator Dashboard interface is in Excalibur Administrator’s Dashboard Manual document

#### Administrator: Sections summary

**Overview**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Overview </td><td> Page with statistics, which provides information about Actions, Devices, Sessions and incidents. They can be shown by date interval. There is a tab with server information too. Server can be rebooted from this place and show Logs from Active Directory Facade.</td></tr>
  <tr><td>Users</td><td> List of all Active Directory users with their registered Tokens. Administrator sees name of geofence fromwhere is user logged.</td></tr>
  <tr><td>Timeline</td><td> Summary view of users activity during a given day.</td></tr>
  <tr><td>Actions</td><td> List of all actions took by every user.</td></tr>
  <tr><td>Sessions</td><td> List of all logged, active, and manual sessions, as well as their history.</td></tr>
  <tr><td>Computers</td><td> List of all computers with their names, Excalibur version, OS and current status information.</td></tr>
  <tr><td>Components</td><td> Lists of all currently deployed Excalibur components and their versions.</td></tr>
  <tr><td>PAM </td><td> List of all PAM resources. Administrator can create PAM resources, sees File transfer and cen search a words in PAM session as wel as preview a recorded PAM sessions</td></tr>
  <tr><td>SAML</td><td>Page for SAML setup</td></tr>
</table>

**Groups**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Users</td><td> List of all groups of users created in Excalibur.</td></tr>
  <tr><td>Computers</td><td> List of all computers groups created in Excalibur.</td></tr>
  <tr><td>Geofences</td><td> List of all groups of geofences created in Excalibur.</td></tr>
</table>

**Security**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Roles</td><td> List of all roles from the company's Active Directory.</td></tr>
  <tr><td>Security policies</td><td> Page to view, edit, add or remove individual policies.</td></tr>
  <tr><td>Incidents</td><td> Lists of all registered incidents in Excalibur.</td></tr>
  <tr><td>Verifications</td><td> List of all verifications that happened or are currently happening in Excalibur.</td></tr>
  <tr><td>Geofences</td><td> Page which serves to manage existing and create new geofences in Excalibur.</td></tr>
  <tr><td>Audit </td><td> Page which provides information about changes in a list.</td></tr>
  <tr><td>Logger </td><td> Logger tab provides information about each action of the user's token as well as statistic of login pervormance and logining.</td></tr>
</table>

**Status**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Versions</td><td> List of all Operating System (OS) versions, Statuses and Excalibur versions (version of a respective component) of every device in Excalibur ecosystem, as well as a summary of all versions currently used.</td></tr>
  <tr><td>API Access tokens</td><td>Setting page for API tokens</td></tr>
  <tr><td>Syslog</td><td> Lists of all errors that happened in Excalibur under every component.</td></tr>

</table>

### Auditor

Some companies can require a role for a person who will control the settings of Excalibur. For this case is the Auditor role in Excalibur. This person has access to Excalibur Dashboard like as Administrator but the Auditor can't execute changes of settings. Auditor sees locatiom fromwhere the user executes action

#### Auditor: Sections summary

**Overview**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Overview </td><td> Page with statistics tabs which provide information about Actions, Devices, Sessions and incidents. They can be shown by date interval. There is a table with server information.</td></tr>
  <tr><td>Users</td><td> List of all Active Directory users with their registered Tokens. Auditor sees name of geofence fromwhere is user logged.</td></tr>
  <tr><td>Timeline</td><td> Summary view of users activity during a given day.</td></tr>
  <tr><td>Actions</td><td> List of all actions took by every user.</td></tr>
  <tr><td>Sessions</td><td> List of all logged, active, and manual sessions, as well astheir history.</td></tr>
  <tr><td>Computers</td><td> List of all computers with their names, Excalibur version, OS and current status information.</td></tr>
  <tr><td>Components</td><td> Lists of all currently deployed Excalibur components and their versions.</td></tr>
  <tr><td>PAM</td><td> List of all PAM resources. Auditor sees PAM detial, File transfer and cen search a words in PAM session as wel as preview a recorded PAM sessions.</td></tr>
</table>

**Groups**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Users</td><td> List of all groups of users created in Excalibur.</td></tr>
  <tr><td>Computers</td><td> List of all computers groups created in Excalibur.</td></tr>
  <tr><td>Geofences</td><td> List of all groups of geofences created in Excalibur.</td></tr>
</table>

**Security**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Roles</td><td> List of all roles from the company's Active Directory.</td></tr>
  <tr><td>Security policies</td><td> Page to view, edit, add or remove individual policies.</td></tr>
  <tr><td>Incidents</td><td> Lists of all registered incidents in Excalibur.</td></tr>
  <tr><td>Verifications</td><td> List of all verifications that happened or are currently happening in Excalibur.</td></tr>
  <tr><td>Geofences</td><td> Page which serves to manage existing and create new geofences in Excalibur.</td></tr>
  <tr><td>Audit </td><td> Page which provides information about changes in a list.</td></tr>
  <tr><td>Logger </td><td> Logger tab provides information about each action of the user's token as well as statistic of login pervormance and logining.</td></tr>
</table>

**Status**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Versions</td><td> List of all Operating System (OS) versions, Statuses and Excalibur versions (version of a respective component) of every device in Excalibur ecosystem, as well as a summary of all versions currently used. </td></tr>
</table>

### Service desk

Service desk is role for technical support of Users. Sevice desk has same access to Excalibur dashboard like Administrator, but It has restricted access to edit data in account and fields such as Policies, Groups, etc. 

#### Service desk: Sections summary
**Overview**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Overview </td><td> Page with statistics tabs which provide information about Actions, Devices, Sessions, Incidents and Report. They can be shown by date interval.</td></tr>
  <tr><td>Users</td><td> List of all Active Directory users with Excalibur app installed and registered into Excalibur. Service desk sees that geofence fromwhere is user logged is checked.</td></tr>
  <tr><td>Timeline</td><td> Summary view of users activity during a given day.</td></tr>
  <tr><td>Actions</td><td> List of all actions took by every user.</td></tr>
  <tr><td>Sessions</td><td> List of all logged, active, and manual sessions, as well as their history.</td></tr>
  <tr><td>Computers</td><td> List of all computers with their names, Excalibur version, OS and current status information.</td></tr>
  <tr><td>Components</td><td> Lists of all currently deployed Excalibur components and their versions.</td></tr>
  <tr><td>PAM</td><td> List of all PAM resources. Service desk sees PAM detial, File transfer and cen search a words in PAM session as wel as preview a recorded PAM sessions.</td></tr>
</table>

**Groups**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Users</td><td> List of all groups of users created in Excalibur.</td></tr>
  <tr><td>Computers</td><td> List of all computers groups created in Excalibur.</td></tr>
  <tr><td>Geofences</td><td> List of all groups of geofences created in Excalibur.</td></tr>
</table>

**Security**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Roles</td><td> List of all roles from the company's Active Directory.</td></tr>
  <tr><td>Security policies</td><td> Page to view, edit, add or remove individualpolicies.</td></tr>
  <tr><td>Incidents</td><td> Lists of all registered incidents in Excalibur.</td></tr>
  <tr><td>Verifications</td><td> List of all verifications that happened or are currently happening in Excalibur.</td></tr>
  <tr><td>Geofences</td><td> Page which serves to manage existing and create new geofences in Excalibur.</td></tr>
  <tr><td>Logger </td><td> Logger tab provides information about each action of the user's token as well as statistic of login pervormance and logining.</td></tr>
</table>

**Status**
<table class="center">
  <col width="20%">
  <tr><th>Section</th><th>Description</th></tr>
  <tr><td>Versions</td><td> List of all Operating System (OS) versions, Statuses and Excalibur versions (version of a respective component) of every device in Excalibur ecosystem, as well as a summary of all versions currently used.</td></tr>
</table>

### Peer

Peer is a special term which is used in policy for verification of users. Peer is not a real role, but it means that user’s accounts created in Active Directory are on the same hierarchy and have the same manager. Users without the same assigned manager are not peers.

## Further materials

[Excalibur Administrator Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)

[Excalibur FAQ](../../faq/excalibur-faq/README.md)