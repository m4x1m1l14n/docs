# Excalibur's ESLint configuration standard

Following section describes steps required for successfull configuration of ESLint linter according to Excalibur internal standards.

## Installation

[eslint-config-xclbr](https://github.com/excalibur-enterprise/eslint-config-xclbr) module contains company defined code formatting rules for ESLint linter.
To use those rules, one must perform several steps:
  

1. install **eslint-config-xclbr module** globally as:

    ``` shell
    npm i --save-dev @excalibur-enterprise/eslint-config-xclbr
    ```

2. install required peer dependences as:

    ``` shell
    npm i install
    ```

3. ESLint behavior is controlled via **.eslintrc** file. Create **.eslintrc** file in root of your project (depending on language used in in projet: JS or TS) with following content:

    JavaScript

    ``` json
    {
        "extends": "@excalibur-enterprise/eslint-config-xclbr"
    }
    ```

    TypeScript

    ``` json
    {
        "extends": "@excalibur-enterprise/eslint-config-xclbr/ts"
    }
    ```

4. add following content to **package.json** in project repository:

    ``` json
    "scripts": {
        "lint": "eslint . --ext .js,.ts",
        "lint-fix": "eslint . --ext .js,.ts --fix"
    },
    ```

5. After this, run one of following commands in project repository (where **.eslintrc** & **package.json** are located):

    ``` shell
    npm run lint     # Checks for errors and warnings 
    npm run lint-fix # Attempt to correct some errors and warnings
    ```

    Under the hood above commands run commands specified in **scripts** section of **package.json** file.

6. ESLint rules are defined in [eslint.js](https://github.com/excalibur-enterprise/eslint-config-xclbr/blob/master/index.js) of [eslint-config-xclbr module](https://github.com/excalibur-enterprise/eslint-config-xclbr). Actions described in step 3. bascially includes all rules from [eslint-config-xclbr module](https://github.com/excalibur-enterprise/eslint-config-xclbr) without any modification. Those rules can be further extended or modified per given project via **.eslintrc** file, see following snippet for example:

    ``` json
    {
        "extends": "@excalibur-enterprise/eslint-config-xclbr/ts",
        "globals": {
            "Logins": "readonly",
            "Registrations": "readonly"
        },
        "rules": {
            "camelcase": 0,
            "no-await-in-loop": 1,
            "no-prototype-builtins": 1
        }
    }
    ```

7. To enable instant code checking against **.eslintrc** in VScode, one must install [VScode ESLint Extension](https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint). To enable code formatting according **.eslintrc** (Shift+Alt+F) & activate [VScode ESLint Extension](https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint) one must append following lines to **settings.json**:

    ``` json
    {
      "editor.defaultFormatter": "dbaeumer.vscode-eslint",
      "eslint.format.enable": true,
      "eslint.run": "onType",
      "javascript.format.enable": false,
      "typescript.format.enable": false
    }
    ```
    
    Depending on your platform **settings.json** file is located here:
    ```
    Windows %APPDATA%\Code\User\settings.json
    macOS $HOME/Library/Application Support/Code/User/settings.json
    Linux $HOME/.config/Code/User/settings.json
    Per project definition .vscode/settings.json
    ```

    <img align="center" src="vscode.jpg" style="margin:0 auto; display: block;">