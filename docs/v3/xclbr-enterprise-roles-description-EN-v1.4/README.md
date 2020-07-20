Excalibur Enterprise Roles Description

Version 1.4

# Table of contents

[Introduction](#introduction)
[How to assign a Manager role in Active Directory](#h.ykuj31f3cz0o)        [2](#h.ykuj31f3cz0o)
[How to assign role in Excalibur Dashboard](#how-to-assign-a-manager-role-in-active-directory)
[Roles description](#h.adk4467k1q7x)        [6](#h.adk4467k1q7x)
[User](#h.wr5epr7jk8oo)        [6](#h.wr5epr7jk8oo)
[Section Summary](#h.36eorjvfncu2)        [6](#h.36eorjvfncu2)
[Overview](#h.nn3nczc75imw)        [6](#h.nn3nczc75imw)
[Manager](#h.ytdfuea7mscx)        [6](#h.ytdfuea7mscx)
[Sections summary](#h.q37tay3s75tw)        [6](#h.q37tay3s75tw)
[Overview](#h.97up0cfbailx)        [6](#h.97up0cfbailx)
[Security](#h.mskyasugmfn6)        [7](#h.mskyasugmfn6)
[Status](#h.rxo74qqk5xt9)        [7](#h.rxo74qqk5xt9)
[Administrator](#h.tu661kdqp2ey)        [7](#h.tu661kdqp2ey)
[Sections summary](#h.2fm1ksnekq2b)        [7](#h.2fm1ksnekq2b)
[Overview](#h.wwym94vbhbeu)        [7](#h.wwym94vbhbeu)
[Groups](#h.yvoa4tsfelu3)        [7](#h.yvoa4tsfelu3)
[Security](#h.ftuecdehq4ie)        [8](#h.ftuecdehq4ie)
[Status](#h.3rwicstyjmvp)        [8](#h.3rwicstyjmvp)
[Auditor](#h.289xszryrcq6)        [8](#h.289xszryrcq6)
[Sections summary](#h.z5ka7qbar8d6)        [8](#h.z5ka7qbar8d6)
[Overview](#h.3q7h341pnd8)        [8](#h.3q7h341pnd8)
[Groups](#h.s1fxaygc9t4q)        [8](#h.s1fxaygc9t4q)
[Security](#h.bonn06va2ffc)        [8](#h.bonn06va2ffc)
[Status](#h.rd99jix175mn)        [9](#h.rd99jix175mn)
[Service desk](#h.abs55vwgqsl)        [9](#h.abs55vwgqsl)
[Sections summary](#h.saq853pb408w)        [9](#h.saq853pb408w)
[Overview](#h.jca4r0ofo6i8)        [9](#h.jca4r0ofo6i8)
[Groups](#h.bmc1zegxa18)        [9](#h.bmc1zegxa18)
[Security](#h.nsw3cm6qwq5b)        [9](#h.nsw3cm6qwq5b)
[Status](#h.gpsffz12zo3p)        [10](#h.gpsffz12zo3p)
[Peer](#h.tpmiy1paeanm)        [10](#h.tpmiy1paeanm)

# Introduction

This document describes roles in Excalibur Enterprise and relations between them. User and Manager roles are set up by Active Directory and Administrator, Auditor and Service Desk are set up by Excalibur Dashboard.

Despite multiple User roles a User might have, everyone is logged into the Dashboard under the User role by default. Regular User only sees his / hers own Actions and Sessions. A deployed Excalibur instance always has at least one User with the Administrator role assigned.

In Dashboard User Interface (UI) in the top left corner, there is a drop-down menu to choose among different User Roles assigned to the User. Each Role implies its own range of capabilities available in the Dashboard.

![](images/image7.png)

Roles in Excalibur are created in two ways. The first is setting from Active Directory (AD) where the user is defined with his/her level on the company's hierarchy. By default, each account created in the Active Directory has a user role in the Excalibur. Manager role and relation between peers are defined too. Second way is to assign the roles for users in the Excalibur dashboard such as Administrator, Service desk and Auditor.

# How to assign a Manager role in Active Directory 

1.  Login to your AD server
2.  Open Server Manager  and select Tools \> Active Directory Administrative Center
3.  Select user from the list and open user details
4.  Add a manager role by selecting other user account
 
![]()

1.  If you want to assign a manager for this user, click on the Edit button on Organization tab part Manager. Fill the name of the manager and confirm it.

If users have the same manager, then users are peers.

![](images/image4.png)

![](images/image3.png)

2.  If you want to assign subordinates to manager, click on the Add button next to Direct reports and fill name of subordinates and save it

![](images/image8.png)

# How to assign role in Excalibur Dashboard

Only Excalibur Administrator can assign the role in Excalibur Dashboard. The procedure how to assign the role for user is following:

1.  Firstly, User have to be assigned to the User group. Procedure how     to assign a user to group is described in Administrator Dashboard Manual
2.  Go to Security section and click on Roles
3.  Select role which you want assign for User group
4.  By clicking on + or - button on the right side you can add or remove user groups from / to list.
5.  Select the group from the list and confirm by the Add or Remove button.
6.  If you want to remove a group from the role, confirm this action.

![](images/image6.png)

![](images/image5.png)

![](images/image2.png)

# Roles description

## User 

By default, each account which is created in Active Directory has a user role. User is a person, an end-user who uses Excalibur to Authenticate and Authorize against Company’s Client(s) and integrations, utilizing his/hers personal Token, and if available on a given Client, manage his/hers sessions. User might also Verify his/hers colleagues (if allowed and required), Reset his/hers own authentication factors, as well as expired password on a Client (if applicable). Every user can also log into the Dashboard, where a regular User only sees his/hers own Actions and Sessions. Detailed description for User Dashboard interface is in Excalibur User’s Dashboard Manual document.

### Section Summary

#### Overview

* Own Overview - Contains user’s Sessions, Actions, Incidents, Tokens, Computers, Accounts, Policies, Groups, Roles and Subordinates organized in tabs.\
* Actions - List of all Actions took by a user, such as Authentication, Authorization, Verification, Registration, Factor reset and Tokenless Authentication.\
* Sessions - List of all Logged, Active, and Manual sessions, as well as their History.
* PAM - List of PAM resources which are assigned to user

## Manager

Manager  is a person who uses Excalibur to Authenticate and Authorize against Company’s Client(s) and integrations, utilizing his/hers personal Token, and if available on a given Client, manage his/hers sessions. Manager might also Verify his/hers colleagues or subordinates (if allowed and required), Reset his/hers own authentication factors, as well as expired password on a Client (if applicable). Every manager can also log into the Dashboard, where a regular Manager can see his/hers own Actions and Sessions. Manager can see and manage settings of his/her subordinates who are managed by him/her. Manager role is set up in the Active Directory by adding subordinates to User account.

### Sections summary

#### Overview

* Overview - Page with statistics tabs which provide information about Actions, Devices, Sessions and incidents. They can be shown by date interval.
* Users - List of all subordinates who are assigned to manager.
* Timeline - Summary view of subordinates activity during a given day.
* Actions - List of all actions took by subordinates.
* Sessions - List of all managers and subordinates logged, active, and manual sessions, as well as their history.
* Computers - List of all computers at manager group, with their names, Excalibur version, OS and current status information.
* PAM - List of PAM resources which are assigned to user

#### Security

* Incidents - Lists of all registered incidents by manager group in Excalibur.
* Verifications - List of all verifications that happened or are currently happening at manager group in Excalibur.

#### Status

* Versions -  List of all Operating System (OS) versions, Statuses and Excalibur versions (version of a respective component) of every device in manager group, as well as a summary of all versions currently used. \
* Errors - Lists of all errors that happened in the manager group under every component.

## Administrator

Administrator is a person in the company who has access to all settings at Excalibur Dashboard and who is responsible for the administration of Excalibur system. Administrator can manage all settings in the Excalibur Dashboard. Detailed description for Administrator Dashboard interface is in  Excalibur Administrator’s Dashboard Manual document

### Sections summary

#### Overview

* Overview - Page with statistics, which provides information about Actions, Devices, Sessions and incidents. They can be shown by date interval. There is a tab with server information too. Server can be rebooted from this place and show Logs from Active Directory Facade .
* Users - List of all Active Directory users with their registered Tokens.
* Timeline - Summary view of users activity during a given day.
* Actions - List of all actions took by every user.
* Sessions - List of all logged, active, and manual sessions, as well as their history.
* Computers - List of all computers with their names, Excalibur version, OS and current status information.\
* Components - Lists of all currently deployed Excalibur components and their versions.
* PAM - List of PAM resources which are assigned to user

#### Groups

* Users - List of all groups of users created in Excalibur.
* Computers -  List of all computers groups created in Excalibur.
* Geofences - List of all groups of geofences created in Excalibur.

#### Security

* Roles - List of all roles from the company's Active Directory.\
* Security policies -  Page to view, edit, add or remove individual policies.\
* Incidents - Lists of all registered incidents in Excalibur.\
* Verifications - List of all verifications that happened or are currently happening in Excalibur.\
* Geofences - Page which serves to manage existing and create new geofences in Excalibur.
* Audit - Page which provides information about changes in a list.

#### Status

* Versions -  List of all Operating System (OS) versions, Statuses and Excalibur versions (version of a respective component) of every device in Excalibur ecosystem, as well as a summary of all versions currently used.
* Errors - Lists of all errors that happened in Excalibur under every component.

## Auditor

Some companies can require a role for a person who will control the settings of Excalibur. For this case is the Auditor role in Excalibur. This person has access to Excalibur Dashboard like as Administrator but the Auditor can't execute changes of settings.

### Sections summary

#### Overview

* Overview - Page with statistics tabs which provide information about Actions, Devices, Sessions and incidents. They can be shown by date interval. There is a table with server information and Facade logs too.
* Users -  List of all Active Directory users with their registered Tokens..
* Timeline - Summary view of users activity during a given day.
* Actions - List of all actions took by every user.
* Sessions - List of all logged, active, and manual sessions, as well astheir history.
* Computers - List of all computers with their names, Excalibur version, OS and current status information.
* Components - Lists of all currently deployed Excalibur components and their versions.
* PAM - List of PAM resources which are assigned to user

#### Groups

* Users - List of all groups of users created in Excalibur.
* Computers -  List of all computers groups created in Excalibur.
* Geofences - List of all groups of geofences created in Excalibur.

#### Security

* Roles - List of all roles from the company's Active Directory.
* Security policies -  Page to view, edit, add or remove individual policies.
* Incidents - Lists of all registered incidents in Excalibur.
* Verifications - List of all verifications that happened or are currently happening in Excalibur.
* Geofences - Page which serves to manage existing and create new geofences in Excalibur.
* Audit - Page which provides information about changes in a list.

#### Status

* Versions -  List of all Operating System (OS) versions, Statuses and Excalibur versions (version of a respective component) of every device in Excalibur ecosystem, as well as a summary of all versions currently used. 
* Errors - Lists of all errors that happened in Excalibur under every component.

## Service desk

Service desk has same access to Excalibur dashboard like Administrator, but Service desk         has restricted access to edit data in account and fields such as Policies, Groups, Location etc.  

### Sections summary
#### Overview

* Overview - Page with statistics tabs which provide information about Actions, Devices, Sessions and incidents. They can be shown by date interval. There is a table with server information too. Server can be restarted from this place and show Logs from Active Directory Facade .
* Users - List of all Active Directory users with Excalibur app installed and registered into Excalibur.
* Timeline - Summary view of users activity during a given day.
* Actions - List of all actions took by every user.
* Sessions - List of all logged, active, and manual sessions, as well as their history.
* Computers - List of all computers with their names, Excalibur version, OS and current status information.
* Components - Lists of all currently deployed Excalibur components and their versions.
* PAM - List of PAM resources which are assigned to user

#### Groups

* Users - List of all groups of users created in Excalibur.
* Computers -  List of all computers groups created in Excalibur.
* Geofences - List of all groups of geofences created in Excalibur.

#### Security

* Roles - List of all roles from the company's Active Directory.
* Security policies -  Page to view, edit, add or remove individualpolicies.
* Incidents - Lists of all registered incidents in Excalibur.
* Verifications - List of all verifications that happened or are currently happening in Excalibur.
* Geofences - Page which serves to manage existing and create new geofences in Excalibur.
* Audit - Page which provides information about changes in a list.

#### Status

* Versions -  List of all Operating System (OS) versions, Statuses and Excalibur versions (version of a respective component) of every device in Excalibur ecosystem, as well as a summary of all versions currently used. 
* Errors - Lists of all errors that happened in Excalibur under everycomponent.

## Peer

Peer is a special term which is used in policy for verification of users. Peer is not a real role, but it means that user’s accounts created in Active Directory are on the same hierarchy and have the same manager. Users without the same assigned manager are not peers.

