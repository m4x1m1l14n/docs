import 'dart:math';

enum QrType {registration, authentication, verification, reserved}
enum ExcaliburAction {login}

Map redis = {};

class Core {
  Random random = new Random();

  //can be only called by authenticated clients
  List<int> getQr(QrType type, int sessionID) {
    // This is server code
    /*
    // FIXME: Why does the client generate sessionID, which is everytime some random number (or timestamp)???
      const sessionID = data[ 'session-id' ];
      if ( !sessionID )
      {
        return {
          status: 'error',
          error: 'unknown_session'
        };
      }


      // FIXME: this.sessions is some kind of cache ....
      if ( !this.sessions.has( sessionID ) )
      {
        this.sessions.set( sessionID, [] );
      }

      // FIXME: every session has list of loginTokens
      const loginTokens = this.sessions.get( sessionID );

      const loginToken = this._generateLoginToken();

      loginTokens.push( loginToken );

      // FIXME: remove first x tokens, so the length is max 6
      if ( loginTokens.length > 6 )
      {
        loginTokens.splice( 0, loginTokens.length - 6 );
      }

      return {
        status: 'ok',
        qr: this._generateQR( loginToken )
      };
     */

    var qr;
    var now = DateTime.now();

    var validUntil;
    var qrToken = _qrToken;

    if(type == QrType.authentication)
    {
      validUntil = now.add(Duration(seconds: 15));
      qr = _generateLoginQR(qrToken);
    }
    else if(type == QrType.registration)
    {
      validUntil = now.add(Duration(seconds: 45)); // or I dont know how long
      qr = _generateRegistrationQR(qrToken);
    }
      redis[qrToken] = {
        'sessionID': sessionID,
        'qr': qr,
        'validity': validUntil
      };

    return qr;
  }

  List<int> _randomHex(int size)
  {
    return List<int>.generate(size, (int index) => random.nextInt(0xffffffff));
  }

  List<int> get _qrToken
  {
    return _randomHex(16);
  }

  List<int> _generateLoginQR(List<int> token)
  {
    // TODO: make actual QR, not just token
    return token;
  }

  List<int> _generateRegistrationQR(List<int> token)
  {
    // TODO: make actual QR, not just token
    return token;
  }

  void setFactors()
  {

  }

  // encryptedCredentials - domain, username, password encrypted by facadePublicKey, sent from client
  List<int> registerAccount({List<int> encryptedCredentials, int sessionID})
  {
    //var res = facade.register(encryptedCredentials);
    // verify Account DB entry and Registration DB entry signatures
    // save this entries to the DB?

    return getQr(QrType.registration, sessionID);
  }

  Map registerToken(int registrationID)
  {
    // wait for factors here
    // will need some flowID to pair factors with this action

    var registrationEntry = {};
    // get Registration DB entry using registrationID
    // verify signature

    // create registrationToken = {userID: userID, timestamp: currentTimestamp, accountID: accountID}
    var registrationToken = {};

    // sign registrationToken
    // sign Registration DB Entry

    return {'ok': true, 'registrationToken': registrationToken, 'registrationEntry': registrationEntry};
  }

  Map completeRegistration(Map registrationIntent, Map userAccountDBEntry, List<int> userCompanyPublicCert)
  {
    // TODO: what does this do?
    // also known as certificates phase
    //https://app.diagrams.net/#G1RaoOP-RH4VkHMSTyzbWvBac4offEhdms


    // verify that userCompanyPublicCert was issued by CA
    // verify signature of userAccountDBEntry
    // verify that information in the issued certificate match Registration / User Account DB entries

    // send userCompanyPublic Certificate and UserAccount DB Entry to the facade

    // Server may perform additional signing of the UserAccount DB Entry based on security policies
    // (for example additional verification by Administrator, Manager or Service Desk operator
    // may follow with each party further signing the signature with its userCompanyPrivateKey).
    // Then, it stores the updated UserAccount DB Entry to the DB and informs the Token about successful registration.

    return {};
  }

  // called from client
  Map setCredentials(List<int> credentials)
  {
    // var map = facade.setCredentials(credentials)
    // map contains cryptopart s and cryptopart t
    // save s to the account DB entry
    // maybe som accountID will be needed?

    // send t to the token
  }

  Map authorize(int clientID, ExcaliburAction action, List<int> auth)
  {

    // get accounts from ClientID and return them to token


    // token sends authenticationIntent signed by userClientPrivateKey for selected account
    // and token cryptopart T encrypted with facadePublicKey

    // verify authenticationIntent
    // verify factors against auth policy

    // fetch server cryptopart S from db

    // send to facade: {
    // s: s,
    // t: t,
    // clientEntry: clientEntry,
    // authenticationIntent: authenticationIntent
    // }

    // facade then sends encrypted password AESEncrypt(R, P) with random passphrase R encrypted using clientPublicKey (from client DB Entry)

    // forward this to client

    var res;

    // not authorized
    if(auth == null)
    {
      //res = token.authorize(action.toString());
    }
    else // already authorized, needs to extend auth validity
    {
      //res = sso.authorize(action.toString());
    }

    //dbService.save(res);

    return res;
  }

  // called by Client
  Map clientPairing(Map authenticationToken, int tokenID)
  {
    // send authenticationToken to token (by tokenID)
    // get AES encrypted userCompanyPublicKey and userClientPublicKey
    // return this to the client

    return {'ok': true};
  }
}


class SSO
{
  Map renewTicket(List<int> ticket)
  {
    return {'ok': true};
  }
}
