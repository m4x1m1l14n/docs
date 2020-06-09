# DB refactoring explained

Since there were severe performance issued with v3. Database for cloud was reviewed to avoid possible issues.

### Audit

First big change was prefering **hard delete** over soft delete.

| operation     | hard | soft | short description |
|:--------------|:----:|:----:|:------------------|
| Setup                     | | :heavy_check_mark: | Involves just setting a *active* flag to 0 |
| Restoring                 | | :heavy_check_mark: | Involves just setting a *active* flag to 1 |
| Querying for active data  | :heavy_check_mark: | | Need to provide *WHERE active = 1* everywhere, easy to forget |
| Querying for audit data   | | :heavy_check_mark: | Data needs to be reconstructed, but since it's less often so it's ok I suppose |
| View Simplicity           | :heavy_check_mark: | | WYSIWYG - What you see is what you get |
| FK integrity              | | :heavy_check_mark: | Sometimes not all related data can be deleted at together (sessions FKs) |
| CRUD operation            | | :heavy_check_mark: | Update is a bit faster than delete + additional insert to audit table |
| QUERY Performance         | :heavy_check_mark: | | Smaller table, no *WHERE active = 0* |
| Unique Index              | :heavy_check_mark: | | Composite unique indexes |
| Cascading                 | :heavy_check_mark: | | Makes imposible to use ON CASCADE feature |

There are some issues with sessions table, see later in [sessions section](#sessions)

From each reference table will be removed columns as
  - active
  - created
  - updated
  - creator
  - signature

See more in **liqd-ql** [audit documentation](https://github.com/excalibur-enterprise/liqd-ql/blob/feature/audit/doc/audit.md)

## Relations

FKs will be added to ensure data integrity since currently there is none. There is one exception and that is sessions table.

## Tables

I propose some following changes to some tables.

### Geofences

<img alt="DB_refactoring_Geofences" src="images/DB_refactoring_Geofences.jpg" width="640">

As I mentioned earlier, geofences table is great candidate for codelist. To my surprise, I found out that there was considered similar behavior but in this way it will be rather simpler and sufficient.

### Groups

<img alt="DB_refactoring_Groups" src="images/DB_refactoring_Groups.jpg" width="640">

Suppose this was ment to be N:M for groups but currently this behaviour is covered by **group_members** which can contain multiple users, clients or groups.

### Sessions

<img alt="DB_refactoring_Sessions" src="images/DB_refactoring_Sessions.jpg" width="640">

Data from sessions table will not be deleting in temrs of audit, since table itself is an audit.

But...

This table will definetely contains the most records. And when considering this table is read quite often, it coud lead to performance problems because: 
  -	Table is queried for **each** time token **reconnects**
  -	Also this is run for **each organization** containing given user

#### Active vs Historical

Therefore I am proposing splitting sessions data to active and historical. Query for admin view might be complicated but it can be easily fixed by splitting UI as well.

Also moving this data will cost something. Same as audit but I considering this is done asynchronously at the background during session reporting, there is no time penalty for user.

But beside that what a great benefit it is to perfomance when quering data for token. This would be definetely be performance problem later as more and more sessions will be created.

#### Related data

Since data from sessions references clients/tokens/accounts, there are some possible problems with hard delete in terms of relation integrity. 

Example: *When sessions refenreces client that is about to be removed but session cannot be removed, the operation fails on FK violation.*

But as far as I know only sessions table whould have such problem. And only if there is queried multiple records.
Therefore I suppose this table to be
  - left without FKs 
  - extended additional columns that are required for getting data for UI table  
  - when requesting client/token/account detail it will be covered with functionality that first looks to reference table, then to audit table - in best case there will be just one select, otherwise and audit record must be reconstructed

Adding additional columns have additional benefit. Consider following scenario:

*An user changes his role to B allowing him for some operation on client, and right after that he changes his role back to A. When quering current data for sessions we get his current data (role A), but he made those changes in sessions with role B.*

This can be recostructed from audit tables and date but very hardly and it is not very easy to see. Therefore it would be nice to have such information directly in sessions table. As bonus queries will be much simpler therefore faster. Currently there are queried additional data for client (name, os), account (username), recordings.

## Server

Audit logic will be moved to repository where audit records will be automatically created. Therefore we want to get rid of **set** method.

Also generating PK will be moved to DB. I am strongly against such functionality to be covered by application logic. Some unimportant tables will have autoincrement. For important tables an random PK will be generated via triggers.
