# Installation Manual

<link rel="stylesheet" type="text/css" media="all" href="/v3/format.css">

## Installation summary

You can find general information, technical description and deployment considerations about Excalibur components in [deployment documentation](../excalibur-deployment-documentation).

Excalibur Enterprise installation process:

1. Excalibur Server installation *(required)*
2. Excalibur Facade installation  *(required)*
3. Excalibur Dashboard administrator registration *(required)*
4. Excalibur Client(s) registration *(optional)*
5. Excalibur TRESK installation *(optional)*

### Content of deployment package

- :package: **excalibur-<customer\>-<version\>.zip***

	- :file_folder: **Server** - [installation files](#installation-package-content) for Excalibur Server component 

	- :file_folder: **Facade** - installation binaries for Excalibur Facade component
		- :package: *excalibur-ad-facade-<version\>-x64-<customer\>-<type\>.msi*

	- :file_folder: **Client** - installation binaries for Excalibur Client component
		- :package: *excalibur-client-<version\>-x86-<customer\>-<type\>.msi*
		- :package: *excalibur-client-<version\>-x64-<customer\>-<type\>.msi*
		
## Excalibur Server installation

### Requirements
- Single-node deployment - consists of one node with full service stack.
<div align="center">
  <table>
    <tr>
			<th></th>
			<th><div align="center">primary</div></th>
		</tr>
		<tr align="center">
			<td align="left">CPU cores</td>
			<td>8</td>
		</tr>
		<tr align="center">
			<td align="left">RAM (min.)</td>
			<td>8GB</td>
		</tr>
		<tr align="center">
			<td align="left">Disk space (min.)</td>
			<td>100GB</td>
		</tr>
		<tr align="center">
			<td align="left">OS (recomended)</td>
			<td colspan="2">Latest Ubuntu LTS<br/>Latest RHEL (min. Maintenance Support)</td>
		</tr>
		<tr align="center">
			<td align="left">Docker (recomended)</td>
			<td colspan="2">Latest</td>
		</tr>
  </table>
</div>

- High Availability deployment - consists of a cluster of at least 3 nodes. Where a pair of nodes (primary, secondary) take over the role of execution and control nodes, the other node (arbiter) is used only for the management of the swarm services.
<div align="center">
  <table>
    <tr>
		<th></th>
			<th><div align="center">primary, secondary</div></th>
			<th><div align="center">arbiter</div></th>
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
			<td align="left">Disk space (min.)</td>
			<td>100GB</td>
			<td>20GB</td>
		</tr>
		<tr align="center">
			<td align="left">OS (recomended)</td>
			<td colspan="2">Latest Ubuntu LTS<br/>Latest RHEL (min. Maintenance Support)</td>
		</tr>
		<tr align="center">
			<td align="left">Docker (recomended)</td>
			<td colspan="2">Latest</td>
		</tr>
  </table>
</div>

!!! note "Docker installation"
	Installation instructions for [Ubuntu](https://docs.docker.com/engine/install/ubuntu/) and [RHEL](https://docs.docker.com/engine/install/rhel/) can be found in the Docker documentation.
	The documentation contains all the necessary information about the currently supported operating systems.

### Installation package content
- :open_file_folder: **config/** - directory with application configuration/customization
	- :open_file_folder: **certificates**
		- :file_folder: **push** - push messages certificates/keys
		- :file_folder: **ssl** - placeholder directory for TLS certificates
		- :file_folder: **xclbr** - certificates for Excalibur components
	- :file_folder: **conf.d** - granulated main configuration *(optional)*
	- :page_facing_up: **excalibur.json** - server`s main configuration file
	- :page_facing_up: **logger.json** - server`s logger configuration file
	- :page_facing_up: **mongodb.json** - storage service configuration
	- :page_facing_up: **db_root_password** - root/failover password for database(s)
	- :page_facing_up: **logo.png** - company logo
	- :page_facing_up: **push.yml** - push messages (gorush) configuration file
- :gear: **excalibur.sh** - main installation and maintenance script
- :page_facing_up: **excalibur-stack.yml** - Excalibur Server service definition
- :page_facing_up: **excalibur-stack-ha.yml** - HA extra stack configuration *(HA variant)*
- :page_facing_up: **excalibur-stack-logging.yml** - Syslog/Siem logging extra options *(optional)*

!!! important
	Do not remove **config/** directory or any **.yml** file during or after installation process. Those files are crucial for correct startup and running of Excalibur Server services.

### Installation with two phases
-  First phase (-o) consist of Docker swarm initialization and appropriate certificate generation, but no docker deploy is done.

	``` bash
	./excalibur.sh install -o -r primary
	```

-  After that phase there is a space for (TLS) certification fine-tuning. You can  swap temporary/self-signed one's (automatically generated during first phase) with ones issued by real CA. To completely finish installation run main scrip again but now with update action.

	``` bash
	./excalibur.sh update -r
	```

### Installation steps - single node variant

Copy the installation package to the server and unpackage it. Precondition for all installation steps is that your working directory/path is set to directory where you unpack deployment package. 

1. Generate application certificates and create local Docker swarm:

	``` bash
	./excalibur.sh install -o
	```
	
	!!! note
		After this step, **certs/** directory is created which contains all certificates and cryptography files.

2. Update TLS/SSL (Dashboard) certificate and private key. *(recomended)*

	``` bash
	cp new_dashboard.crt ./certs/dashboard.crt
	cp new_dashboard.key ./certs/dashboard.key
	```

	!!! note
		This step is optional but highly recommended. If you decide to do it later, than follow appropriate steps from [Administration manual](../excalibur-administrator-manual).

3. Adjust main (server) configuration. *(optional)*

	``` bash
	vim ./config/excalibur.json
	```

	!!! note
		You can find full description of configuration options in [Administration manual](../excalibur-administrator-manual). 

4. Deploy (updated) stack configuration into local Docker Swarm:

	``` bash
	./excalibur.sh update -l
	```

5. Check system status

	``` bash
	./excalibur.sh status
	```
	
6. Follow server`s [post installation steps](#post-installation-steps)

### Installation steps - HA variant

<p>
  <div class="lightgallery" style="text-align:center;">
    <a href="../excalibur-deployment-documentation/images/image2.png">
      <img alt="!Description" src="../excalibur-deployment-documentation/images/image2.png" />
    </a>
  </div>
</p>

Copy the installation package to **all** nodes on **same** path and unpackage it. Precondition for all installation steps is that your working directory/path is set to directory where you unpack deployment package. 

1. System installation steps on primary node - **node \#1**

	1. Generate application certificates and create Docker swarm:

		``` bash
		./excalibur.sh install -sor primary
		```

		!!! note 
			During installation you must provide ip address of node \#1 node!
			Script generates swarm join token for installation on other HA nodes.

	2. Update TLS certs. *(recomended)*

		!!! note
			This step is optional but highly recommended. If you decide to do it later, than follow appropriate steps from Administration manual.

	3. Deploy (updated) stack configuration into Docker Swarm:

		``` bash
		./excalibur.sh update -lsr
		```

2. System installation steps on secondary node - **node \#2**

	1. Join node into already created swarm as secondary role:

		``` bash
		./excalibur.sh install -sr secondary
		```

		!!! note
			During installation you must provide ip address of node \#1 (primary) node and swarm join token!

3. System installation steps on arbiter node - **node \#3**

	1. Join node into already created swarm as arbiter role:

		``` bash
		./excalibur.sh install -sr arbiter
		```

		!!! note
			During installation you must provide ip address of node \#1 (primary) node and swarm join token!

4. Database replication steps on secondary node - **node \#2**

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

5. Database replication steps on primary node - **node \#1**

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

6. Recordings storage replication steps on primary node - **node \#1**

	1. Enable recordings storage master-master replication

		``` bash
		./excalibur.sh ha mongo -r
		```

	- Check MongoDB replication status

		``` bash
		./excalibur.sh ha mongo -s
		```

7. Follow server`s [post installation steps](#post-installation-steps)

### Post-installation steps

1. [Excalibur Facade component installation](#excalibur-facade-component-installation)

2. Very first administrator registration
	1. Load the Excalibur Dashboard on the browser
	1. Fill Active Directory username and administrator password to the shown registration form
	1. Install the mobile app to the administrator's phone [Excalibur User Manual](../../getting-started/excalibur-user-manual/README.md).
	1. Scan the schown registration QR from the Excalibur Dasboard screen and finish the registration

	!!! Warning
		The registered administrator is automatically the Excalibur system administrator with the highest rights in the Dashboard console.
				
3. [Excalibur Client component installation](#excalibur-client-component-installation)

### Additional configuration options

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

## Excalibur Server uninstall

### Uninstall - single node variant

1. Uninstall application files, remove application stack and leave Docker Swarm:

	``` bash
	./excalibur.sh uninstall
	```

### Uninstall - HA variant

1. Uninstall steps on primary node - **node \#3**

	1. Uninstall application files on arbiter node and leave Docker Swarm:

		``` bash
		./excalibur.sh uninstall
		```

2. Uninstall steps on primary node - **node \#2**

	1. Uninstall application files on secondary node and leave Docker Swarm:

		``` bash
		./excalibur.sh uninstall
		```

3. Uninstall steps on primary node - **node \#1**

	1. Uninstall application files on primary node, remove application stack and leave Docker Swarm:

		``` bash
		./excalibur.sh uninstall
		```

### Uninstall - manual cleanup (In case of automatic uninstall failure)

- Uninstall steps are same for all nodes and instalation types

	1. Leave Docker Swarm:

		``` bash
		docker swarm leave --force
		```

	2. Clean all volumes, containers, images and networks

		``` bash
		docker system prune --all --volumes --force
		```
		
	3. Remove remaining persistent storage data or instalation specific files manually from the host file system


## Excalibur Facade component installation

### Requirements
<div align="center">
  <table>
		<tr>
			<th></th>
			<th>Excalibur Facade</th>
		</tr>
		<tr align="center">
			<td align="left">OS</td>
			<td>Microsoft Windows Server 2008 R2 and higher</td>
		</tr>
		<tr align="center">
			<td align="left">CPU (min.)</td>
			<td>2 GHz</td>
		</tr>
		<tr align="center">
			<td align="left">RAM (min.)</td>
			<td>2 GB</td>
		</tr>
		<tr align="center">
			<td align="left">Disk space (min.)</td>
			<td>5 MB</td>
		</tr>
		<tr align="center">
			<td align="left">Services</td>
			<td>gMSA or ADDC</td>
		</tr>
  </table>
</div>

!!! note
	Used disk space depends on Excalibur Facade usage and debug level.

!!! important
	For further information please see the detailed documentation [AD Facade Manual](../../setup/excalibur-ad-facade-manual/README.md).

### Installation steps (gMSA account)

1.  Install gMSA to the computer, which is domain controller.
2.  Install AD modul for Windows PowerShell.
3.  Create a gMSA account on AD.
4.  Assign the appropriate rights to the created account [AD Facade Manual](../../setup/excalibur-ad-facade-manual/README.md).
5.  Configure created account to the target computer (AD).
6.  Install delivered installation package to the AD domain controller.

!!! note
    Installation via Active Directory Domain Controller (ADDC) is recommended, as this simplifies the installation and subsequent updates of the component. 

## Excalibur Client component installation

### Requirements
<div align="center">
  <table>
		<tr>
			<th></th>
			<th>x86</th>
			<th>x64</th>
		</tr>
		<tr align="center">
			<td align="left">OS (min.)</td>
			<td>Windows 7 (SP1) x86</td>
			<td>Windows 7 (SP1) x64</td>
		</tr>
		<tr align="center">
			<td align="left">RAM (min.)</td>
			<td>1 GB</td>
			<td>2 GB</td>
		</tr>
		<tr align="center">
			<td align="left">Disk space (min.)</td>
			<td>20 MB</td>
			<td>20 MB</td>
		</tr>
		<tr align="center">
			<td align="left">Software</td>
			<td colspan="2">Internet Explorer 9 and higher</td>
		</tr>
  </table>
</div>

!!! note
	Used disk space depends on Excalibur Client usage and debug level.

!!! important
	For further information please see the detailed documentation [Client Manual](../../setup/excalibur-client-manual/README.md).

### Installation steps

1. Run the supplied [msi](#content-of-deployment-package) installation package
2. Follow the instructions of the installation program
3. Start using Excalibur Client after logout current session.

!!! note
	After successful installation it is recommended to perform [online login](../../getting-started/excalibur-user-manual/#online-login) to test Excalibur Client functionality and to generate offline tokens for future [OTP logins](../../getting-started/excalibur-user-manual/#otp-login)

!!! important
	Excalibur Client can be fully installed using automated tools.

## Excalibur TRESK component installation

### Overview

### Requirements
<div align="center">
  <table>
		<tr>
			<th></th>
			<th>Excalibur TRESK-VM</th>
		</tr>
		<tr align="center">
			<td align="left">OS</td>
			<td>Ubuntu</td>
		</tr>
		<tr align="center">
			<td align="left">CPU (min.)</td>
			<td>2 GHz</td>
		</tr>
		<tr align="center">
			<td align="left">RAM (min.)</td>
			<td>2 GB</td>
		</tr>
		<tr align="center">
			<td align="left">Disk space (min.)</td>
			<td>10 GB</td>
		</tr>
		<tr align="center">
			<td align="left">Services</td>
			<td>Docker</td>
		</tr>
  </table>
</div>

### Installation steps
1. Generate run script
2. Execute run script on TRESK-VM
3. ...

## Further materials

[Excalibur User Manual](../../getting-started/excalibur-user-manual/README.md)

[Excalibur Administrattor Dashboard Manual](../../getting-started/excalibur-administrator-dashboard-manual/README.md)

[Excalibur Client Installation Manua](../../setup/excalibur-client-installation-manual/README.md)

[Excalibur AD Facade manual](../../setup/excalibur-ad-facade-manual/README.md)

[Excalibur Whitepaper](../../whitepapers/excalibur-whitepaper/README.md)

[Excalibur Tresk Whitepaper](../../whitepapers/excalibur-tresk-whitepaper/README.md)
