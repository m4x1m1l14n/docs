# Disaster Recovery Procedures

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Introduction

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th colspan="2">Disaster Recovery Procedures</th></tr>
    <tr><td>Prerequisites for the application:</td><td>The application is fully functional / running - automatically reconnect and replication of sessions in case of problems works</td><tr>
    <tr><td>Goal of the document:</td><td>The primary goal of the document is to describe the procedure according to which IT Ops will be able to restore the full functionality of the application in various types of outages. The second goal is to record the behavior of the application in the mentioned outages.</td><tr>
    <tr><td>Abbreviations:</td><td>AS - Application server, DB - Database, FS - Filesystem, OS - Operation system, P - Primary, S - Secondary</td><tr>
    <tr><td>The document is supplied by:</td><td>Delivery manager</td><tr>
    <tr><td>The document is accepted by:</td><td>IT Ops</td><tr>
</table>

## Application Server Outage

For all AS platforms

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 01: AS - CPU works on 100% on OS where AS runs</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring or servlet monitoring. The application runs on both sides of the AS</td><td rowspan="0" style="vertical-align: middle">After releasing the OS resources, the response / functionality of the application should be restored. If this is not the case, a restart of the application is required</td></tr>
    <tr><td>2</td><td>Use CPU at 100% on the OS where all instances of AS are running. Necessary cooperation of OS admins</td></tr>
    <tr><td>3</td><td>Login of testers to the application</td></tr>
    <tr><td>4</td><td>Testing and evaluation of application behavior</td></tr>
</table>

<p></p>

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 02: AS - Filesystem filling where AS runs</th><th>The procedure to be performed to make the application fully functional again</th</tr>
    <tr><td>1</td><td>Application run control and log monitoring or servlet monitoring. The application runs on both sides of the AS</td><td rowspan="0" style="vertical-align: middle">After releasing the FS, a restart of the application is required. External components connect automatically after AS recovery.</td></tr>
    <tr><td>2</td><td>Login of testers to the application</td></tr>
    <tr><td>3</td><td>Fill FS to 100%, where all AS instances are running. / Tmp, / logs, / opt, / data should be considered</td></tr>
    <tr><td>4</td><td>Testing and evaluation of application behavior</td></tr>
</table>

<p></p>

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 03: AS Full disaster (more time consuming):</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Stop all application components, nodes, and admin servers of the platform.</td><td rowspan="0" style="vertical-align: middle">AS is started automatically at OS startup.</td></tr>
    <tr><td>2</td><td>Execution of full archiving of the whole environment, standard backup, tar of important mount points</td></tr>
    <tr><td>3</td><td>OS crash simulation</td></tr>
    <tr><td>4</td><td>Restore an OS</td></tr>
    <tr><td>5</td><td>Restore a backup</td></tr>
    <tr><td>6</td><td>Environment start, connection control to admin console, application start</td></tr>
</table>

## Database Outage

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Scenario 01: DB - Database outgoing (Single instance DB)</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring or servlet monitoring. The application runs on both sides of the AS</td><td rowspan="0" style="vertical-align: middle">The application has the ability to automatically reconnect to the database.</td></tr>
    <tr><td>2</td><td>Restart DB</td></tr>
    <tr><td>3</td><td>Test the basic functionality of the application after booting the DB</td></tr>
</table>

!!! Note
    For applications that also work in the so-called "closing" mode (so-called EndOfDay processing, etc.) it is necessary to execute the scenario 01 DB during this processing.

## LDAP Outage

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 01: LDAP - DNS failover</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring</td><td rowspan="0" style="vertical-align: middle">Excalibur Facade has the ability to automatically reconnect to LDAP.</td></tr>
    <tr><td>2</td><td>Primary LDAP server failure during application run, functionality testing. The application should re-resolve the LDAP DNS record</td></tr>
    <tr><td>3</td><td>Test the basic functionality of the application</td></tr>
</table>

<p></p>

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 02: LDAP - Complete outage</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring</td><td rowspan="0" style="vertical-align: middle">Excalibur Facade has the ability to automatically reconnect to LDAP.</td></tr>
    <tr><td>2</td><td>Disable all LDAP servers while the application is running. Functionality testing. Subsequent start of LDAP servers.</td></tr>
    <tr><td>3</td><td>Test the basic functionality of the application</td></tr>
</table>

## Another Outages

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 01: Excalibur Facade (gMSA) - Correct stop of the secondary server (AS is connected to the secondary server before tracking)</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring or servlet monitoring.</td><td rowspan="0" style="vertical-align: middle">Excalibur Facade has the ability to automatically reconnect to AS</td></tr>
    <tr><td>2</td><td>Administrator stops the primary server</td></tr>
    <tr><td>3</td><td>Login of testers to the application</td></tr>
    <tr><td>4</td><td>Start primary server</td></tr>
    <tr><td>5</td><td>Testing, the ideally activity that lasts longer.</td></tr>
    <tr><td>6</td><td>Correct stop of the secondary server</td></tr>
    <tr><td>7</td><td>Requests should be redirected to primary server</td></tr>
    <tr><td>8</td><td>Testing and evaluation of application</td></tr>
    <tr><td>9</td><td>Repeat the entire test, but reverse the server tracking order</td></tr>
</table>

<p></p>

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 02: Excalibur Facade (gMSA) - Killing the secondary server (AS is connected to the secondary server before tracking)</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring or servlet monitoring.</td><td rowspan="0" style="vertical-align: middle">Excalibur Facade has the ability to automatically reconnect to AS</td></tr>
    <tr><td>2</td><td>Administrator stops the primary server</td></tr>
    <tr><td>3</td><td>Login of testers to the application</td></tr>
    <tr><td>4</td><td>Start primary server</td></tr>
    <tr><td>5</td><td>Testing, the ideally activity that lasts longer.</td></tr>
    <tr><td>6</td><td>Stop of the secondary server (KILL)</td></tr>
    <tr><td>7</td><td>Requests should be redirected to primary server</td></tr>
    <tr><td>8</td><td>Testing and evaluation of application</td></tr>
    <tr><td>9</td><td>Repeat the entire test, but reverse the server tracking order</td></tr>
</table>

<p></p>

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 03: Excalibur Facade (gMSA) - Complete outage</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring</td><td rowspan="0" style="vertical-align: middle">Excalibur Facade has the ability to automatically reconnect to AS</td></tr>
    <tr><td>2</td><td>Shutting down Excalibur Facade servers while the application is running. Functionality testing. Subsequent launch of Excalibur Facade servers.</td></tr>
    <tr><td>3</td><td>Test the basic functionality of the application</td></tr>
</table>

<p></p>

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 04: Excalibur Facade (ADDC) - CPU utilization at 100% on the OS where the facade service is running</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring</td><td rowspan="0" style="vertical-align: middle">After releasing the OS resources, the response / functionality of the component should be restored. If this is not the case, a service restart is required.S</td></tr>
    <tr><td>2</td><td>Use CPU at 100%. Necessary cooperation of OS admins.</td></tr>
    <tr><td>3</td><td>Testing and evaluation of application</td></tr>
</table>

<p></p>

<table class="center">
    <col width="5%">
    <col width="45%">
    <tr><th>Step No.</th><th>Activity 05: Excalibur Facade (ADDC) - Fill the file system where the facade service is running</th><th>The procedure to be performed to make the application fully functional again</th></tr>
    <tr><td>1</td><td>Application run control and log monitoring</td><td rowspan="0" style="vertical-align: middle">After releasing the FS, a service restart is required.</td></tr>
    <tr><td>2</td><td>Fill FS to 100%. Necessary cooperation of OS admins.</td></tr>
    <tr><td>3</td><td>Testing and evaluation of application</td></tr>
</table>

## Further materials

[Excalibur Application Monitoring](../../troubleshooting/excalibur-app-monitoring/README.md)

[Excalibur Administrator Manual](../../setup/excalibur-administrator-manual/README.md)