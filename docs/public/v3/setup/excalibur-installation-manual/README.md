# Installation Manual

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Installation summary

### High level architecture of system

<p>
  <div class="lightgallery" style="text-align:center;" >
      <a href="images/image1.png">
      <img alt="!Description" src="images/image1.png" width="75%"/>
    </a>
      </div>
</p>

### Content of installation deployment

- :package: Blabla.zip
	- :file_folder: **SERVER** - provides a persistent network and storage central point as well as a web management interface - Dashboard.
		- :package: *excalibur\_server\_\<version\>.zip*

	- :file_folder: **FACADE** - integrated component to Active Directory (AD) and runs as system service via Directory Replication Service (DRS).
		- :package: *excalibur\_activedirectory\_facade\_\<version\>.msi*

	- :file_folder: **CLIENT** - any endpoint that requires a user to log in or authorize using their token.
		- :package: *excalibur\_client\_\<version\>.msi* 

!!! note
	**TOKEN** ( *PlayStore: Excalibur, AppStore: Excalibur* ) - Excalibur mobile application, which is mainly used for user interaction - factor verification, session display, etc.
 
### Server installation

Requirements:
<div align="center">
  <table>
    <tr>
			<th></th>
			<th>primary, secondary</th>
			<th>arbiter</th>
		</tr>
		<tr align="center">
			<td align="left">CPU cores</td>
			<td>8</td>
			<td>2</td>
		</tr>
		<tr align="center">
			<td align="left">RAM (min.)</td>
			<td>8GB</td>
			<td>4GB</td>
		</tr>
		<tr align="center">
			<td align="left">Disc space (min.)</td>
			<td>100GB</td>
			<td>20GB</td>
		</tr>
		<tr align="center">
			<td align="left">OS</td>
			<td colspan="2">Ubuntu 18.06, RHEL 7.x</td>
		</tr>
		<tr align="center">
			<td align="left">Docker</td>
			<td colspan="2">>= 20.10.x</td>
		</tr>
  </table>
</div>

!!! note ""
    For Single node variant uses `primary` configuration.

!!! important
    Installation of fully functional Excalibur Server without cooperation with Excalibur or its implementation partners is almost impossible. Please contact developers or partners to plan and support installation process.

Copy the installation package to the server and unpackage it.

-   Installation package content
    -  **excalibur.sh** - installation and control script
    -  **excalibur-stack.yml** - Excalibur Server service definiton
    -  **excalibur-stack-ha.yml** - HA extra stack configuration
    -  **excalibur-stack-logging.yml** - Syslog/Siem logging extra options
    -  **config/** - directory with application configurations/customizations

#### Installation with two phases
-  First phase (-o) consist of Docker swarm initialization and appropriate certificate generation, but no docker deploy is done.

	``` bash
	./excalibur.sh install -o -r primary
	```

-  After that phase there is a space for (TLS) certification fine-tuning. You can  swap temporary/self-signed one's (automatically generated during first phase) with ones issued by real CA. To completely finish installation run main scrip again but now with update action.

	``` bash
	./excalibur.sh update -r
	```

#### **Installation steps - Single node variant**

Predpokladame ze mate pripraveny a rozbaleny instalacny balicek na ceste blabla a v terminaly sa nachadzate na workingdir.

1. Generate application certificates and create local Docker swarm:

	``` bash
	./excalibur.sh install -o
	```

2. Update TLS/SSL (Dashboard) certificate and private key. *(recomended)*

	``` bash
	cp new_dashboard.crt ./certs/dashboard.crt
	cp new_dashboard.key ./certs/dashboard.key
	```

	!!! note
		krok sa da preskocit a spravit neskor, odkaz na administratorsku prirucku a tam na prislusnu sekciu

3. Adjust main (server) configuration. *(optional)*

	``` bash
	vim ./config/excalibur.json
	```

	!!! note
		popis configuracnych opsnov bude v administratorskej prirucke

4. Deploy (updated) stack configuration into local Docker Swarm:

	``` bash
	./excalibur.sh update -l
	```

5. Check system status

	``` bash
	./excalibur.sh status
	```

#### **Installation steps - HA variant**

1. System installation steps on primary node - **ha1**

	1. Generate application certificates and create Docker swarm:

		``` bash
		./excalibur.sh install -sor primary
		```

		!!! note 
			During installation you must provide ip address of ha1 node!
			Script generates swarm join token for installation on other HA nodes.

	2. Update tls certs. *(recomended)*

	3. Deploy (updated) stack configuration into Docker Swarm:

		``` bash
		./excalibur.sh update -lsr
		```

2. System installation steps on secondary node - **ha2**

	1. Join node into already created swarm as secondary role:

		``` bash
		./excalibur.sh install -sr secondary
		```

		!!! note ""
			During installation you must provide ip address of ha1 (primary) node and swarm join token!

3. System installation steps on arbiter node - **ha3**

	1. Join node into already created swarm as arbiter role:

		``` bash
		./excalibur.sh install -sr arbiter
		```

		!!! note ""
			During installation you must provide ip address of ha1 (primary) node and swarm join token!

4. Database replication steps on secondary node - **ha2**

	1. Dump database from primary node

		``` bash
		./excalibur.sh ha db -D
		```

	2. Clear excalibur database on secondary node

		``` bash
		./excalibur.sh ha db -C
		```

	3. Apply database dump from primary node

		``` bash
		./excalibur.sh ha db -A
		```

5. Database replication steps on primary node - **ha1**

	1. Enable database master-master replication

		``` bash
		./excalibur.sh ha db -e
		```

	- Check MariaDB replication status

		``` bash
		# show master status
		./excalibur.sh ha db -m

		# show secondary status
		./excalibur.sh ha db -s
		```

6. Recordings storage replication steps on primary node - **ha1**

	1. Enable recordings storage master-master replication

		``` bash
		./excalibur.sh ha mongo -r
		```

	- Check MongoDB replication status

		``` bash
		./excalibur.sh ha mongo -s
		```

#### **Additional configuration options**

If Docker operates behind proxy update docker service file located at `/lib/systemd/system/docker.service` and restart docker service.
```
[Service]
  Environment="HTTPS_PROXY=https://proxy.example.com:443/"
  Environment="NO_PROXY=docker-registry.local"
  .
  .
  .
```

``` bash
systemctl restart docker.service
```

Optional logging - rsyslogd configuration
``` bash
cat << EOF > /etc/rsyslog.d/excalibur-logger.conf
# provides UDP syslog reception
module(load="imudp")
input(type="imudp" port="514")

# provides TCP syslog reception
module(load="imtcp")
input(type="imtcp" port="514")

if( re_match( $syslogtag, 'excalibur-(proxy|db-primary|db-secondary|mongodb-primary|mongodb-secondary|mongodb-arbiter)') ) then {
  # write to file
  action(type="omfile" file="/var/log/excalibur-system.log")
  stop
}

if( $syslogtag startsWith 'excalibur') then {
  # write to file
  action(type="omfile" file="/var/log/excalibur.log")
  stop
}
EOF
```
```
systemctl restart rsylog.service
```

To store Recordings on custom host location please update volume section in ```excalibur-stack.yml``` file.
```
volumes:
  exc-mongodb-data:
    driver: local
    driver_opts:
      type: none
      o: bind
      device: /my-custom-location
```

### Facade installation

-   Requirements:
    -   OS: Microsoft Windows Server 2008 R2 alebo novší
    -   gMSA, alebo ADDC

Installation under gMSA account:

-   Install gMSA to the computer, which is domain controller.
-   Install AD modul for Windows PowerShell.
-   Create a gMSA account on AD.
-   Assign the appropriate rights to the created account [Excalibur AD Facade manual](../../setup/excalibur-ad-facade-manual/README.md).
-   Configure created account to the target computer (AD).
-   Install delivered installation package to the AD domain controller.

!!! note
    Installation via Active Directory Domain Controller (ADDC) is recommended, as this simplifies the installation and subsequent updates of the component. 

### Administrator registration - Dashboard

-   Load the Excalibur Dashboard on the browser.
-   Fill Active Directory username and administrator password to the shown registration form
-   Install the mobile app to the administrator's phone [Excalibur User Manual](../../getting-started/excalibur-user-manual/README.md).
-   Scan the schown registration QR from the Excalibur Dasboard screen and finish the registration

!!! Note
        The registered administrator is automatically the Excalibur system administrator with the highest rights in the Dashboard console.

### Endpoint clients installation

-   Requirements:
    -   OS: Windows 7 Service Pack 1 (SP1) and higher
    -   RAM: min 1GB for 32bit version, 2GB for 64bit version
    -   HDD: 20MB disc space + log files (depends on usage & debug level)
    -   Internet Explorer 9 and higher

#### Manual installation:

-   Run the supplied msi client installation package and follow the instructions of the installation program. 
-   After successful installation, the client is ready for subsequent login (Lock/Logout of the computer is needed).

#### Automated installation:

-   There is also a fully autonomous installer that can be deployed using automated tools.

## Further materials

[Excalibur User Manual](../../getting-started/excalibur-user-manual/README.md)

[Excalibur Administrattor Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)

[Excalibur Client Installation Manua](../../setup/excalibur-client-installation-manual/README.md)

[Excalibur AD Facade manual](../../setup/excalibur-ad-facade-manual/README.md)

[Excalibur Whitepaper](../../whitepapers/excalibur-whitepaper/README.md)

[Excalibur Tresk Whitepaper](../../whitepapers/excalibur-tresk-whitepaper/README.md)
