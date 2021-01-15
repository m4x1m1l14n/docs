# Excalibur Actions

## Registration

1. User enters credentials (username, password) and email address.
1. a. User's credentials are send to the `server`, then forwarded to `Facade`,

    b. where they are confirmed against identity store

    c. Result is returned to `server`.

1.  When entered credentials are valid, email with "magic" link (and fallback OTP -- One-Time-Password) is generated and send to entered email address [[1](#notes)].
1. a. User opens this email on any device,

    b. clicks on "magic" link (or rewrites OTP code [[2](#notes)]) proving he owns entered email address.

    c. OTP code is validated on the server and result is send back to client.

1. When email address is validated QR code is generated and shown to the user.
1. User scans registration QR code with Excalibur mobile application.
1. a. User provides biometrics or PIN [[3](#notes)].
    `Token` validates biometrics locally.

    b. At the same time `token` send other factors to the `server`.
   
    c. `Server` validates all factors and policies and returns result.
   
1. When all policies and factors are valid, `token` sends registration data together with login data to the `server`.
1. User is registered and automatically logged in using login data.


![Excalibur registration](./exc-reg.svg)


***
#### Notes:
- [1]: OTP is needed when users cannot access mail client on the same device he is registering, e.g. registration via Windows client -- cannot login to open email
- [2]: When he opened email on another device where he is registering.
- [3]: PIN code is used, when biometrics are not available.

---

## Authentication 
1. `Client` generates authorization QR code.
1. User scans QR code with Excalibur applications.
1. a. Mobile application asks user for biometrics
	
	b. simultaneously sends factors (locations, biometrics, ...) to the `Excalibur server`.
   
	c. `Server` verifies factors and policies and return result.
   
1. a. When factors and policies are valid, `token` sends its crypto part to the server. 
	        Crypto part is encrypted with `facade's public key`, so only the `facade` can reads it.
    
    b. This message is forwarded together with `server crypto parts` to the `facade`.
   
1. `Facade` reconstructs the password and encrypts it with random key, which is then encrypted with `client's public key`. 
1. Encrypted random key with encrypted password is sent back to `client` through `server`.
1. `Client` decrypts password with it's `private key` and uses it for login.
   
![Excalibur authentication](./exc-auth.svg)
