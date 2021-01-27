# DB

TODO

## Naming conventions

### Table names

Tables are named in singular PascalCase

DOs
```
Company
User
UserCertificate
```

DONTs
```
company
USER
userCertificate
```

### Column names

Columns are named in singular camelCase

DOs
```
name
surname
postalCode
userCertificate
```

DONTs
```
Name
SURNAME
PostalCode
usercertificate
```

### Primary key names

```
PK_Table
```

### Foreign key names

```
FK_SourceTable_column_TargetTable_column
```

### Index names

```
IDX_Table_column
```

### Unique index names

```
UQ_Table_column1_columnN
```
