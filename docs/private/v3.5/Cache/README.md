# Cache
Excalibur uses Redis as cache for multiple purposes.

## Install
- TODO

## Import
- TODO

## Usage:
- TODO
```ts
this.QRCache = new Cache( {
    defaultTTL: 60 * 1000,
    resolution: 90 * 1000
} );
```

### Cache list
Types can be found in [common.ts](https://github.com/excalibur-enterprise/excalibur-server-v3.5/blob/feature/v35/services/core/src/common.ts).

List of all caches used in Excalibur:

#### QR Codes cache: 
```ts
QRCache : Cache<AuthToken[]>;
```
Types:
 - `sessionID: number`
 - `authToken: string` - random string in `hex` format
 
Format: `sessionID: authToken[]`

---

#### LoginStatus cache
```ts
loginStatusCache: Cache<ILoginEntry>;
```
Types:
 - ```ts
   interface ILoginEntry
   {
       sessionID: SessionID,
       status: ELoginStatus,
       data?: {
           clientID: ClientID,
           userID: UserID
       }
   }
   ```
- `sessionID: number`
- `enum ELoginStatus {resolved, waiting, expired}`
- `ClientID: number`
- `UserID: number`

Format: `sessionID: ILoginEntry`

---

#### DeviceStatus cache
Device can be token, or client. Format will be:
```
CONNECTED_CLIENT_{ID} : true | false
CONNECTED_TOKEN_{ID}  : true | false
```
This should be set by `Token service` or `Client service` every time device connects / disconnects.
I would also be nice to fire event, when device connects / disconnects, so some service can listen to that event.

---

### Usage:
#### `getLoginQR(sessionID: number): QRCode` :
 - Called when client (dashboard) requests QR Code
 - **`QRCache`** - `authToken` used in QRCode is saved in a cache: `QRCache.set(sessionID, [authToken])`
    - when client sends same sessionID, new QR Code is returned and new `authToken` is appended to `QRCache`: `QRCache.get(sessionID).push(authToken)`
    - Each `authToken` is valid only for 15 seconds, which means `QRCode` is also valid for 15 seconds
 - **`loginStatusCache`** - each call new `loginStatus` is created and saved in a cache: 
    ```
    loginStatusCache.set(authToken, {
        sessionID: sessionID,
        status: ELoginStatus.waiting
    });
    ```
   - `loginStatusCache` also expires after 15 seconds.
    
#### `onLogin(..., authToken: string, ...): status` :
 - previously called `onAuthorize`
 - called from `Token`
 - returns only status of action (token does not need more)
 - **`loginStatusCache`** - using `authToken` retrieves `loginStatus` from cache: `loginStatusCache.get(authToken)`
    - `if( !loginStatus || loginStatus.status !== ELoginStatus.waiting )` => QR Code expired
    - After successful login `status` is changed to `ELoginStatus.resolved`

#### `registerAccount(..., sessionID: number, ...): QRCode` :
 - TODO
    
