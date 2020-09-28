enum QrType {registration, authentication, verification, reserved}
enum ExcaliburAction {login}

class Core
{
  //can be only called by authenticated clients
  List<int> generateQr(QrType type)
  {
    return [1,2,3,4,5];
  }

  void setFactors()
  {

  }

  // encryptedCredentials - domain, username, password encrypted by facadePublicKey, sent from client
  List<int> registerAccount({List<int> encryptedCredentials})
  {
    //var res = facade.register(encryptedCredentials);
    // verify Account DB entry and Registration DB entry signatures
    // save this entries to the DB?

    return generateQr(QrType.registration);
  }

  Map registerToken(int registrationID)
  {
    // wait for factors here
    // will need some flowID to pair factors with this action

    var registrationEntry = {};
    // get Registration DB entry using registrationID
    // verify signature

    // create registrationToken = {userID: userID, timestamp: currentTimestamp, accountID: accountID})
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
