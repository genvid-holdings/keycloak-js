# Keycloak JS

This repo is a fork of `keycloak-js` library published by Keycloak [here](https://github.com/keycloak/keycloak/tree/main/js/libs/keycloak-js).

We have an upstream branch `upstream-keycloak-js/release/21.0` for the original code, and the `main` branch contains the code modified by Genvid. The naming of the upstream branch is based on the version of the Keycloak sdk that's being used.

`keycloak-js` is the library needed to authenticate web or mobile apps. By default, it supports the
mobile apps built with Cordova, but, for Genvid needs we needed the support for Capacitor apps which the original one (v21.0.1) did not have.

In this repo, we added `capacitor-native` adapter to handle the authentication flow for the mobile apps built with Capacitor. The modified file is [here](https://bitbucket.org/genvidtech/keycloak-js/src/main/src/keycloak.js).

The documentation for Keycloak javascript adapters can be found in the [Keycloak documentation](https://www.keycloak.org/docs/latest/securing_apps/index.html#_javascript_adapter).

## Local Development

Clone the repo, navigate to the root and run the following commands:

```
  npm install
  npm run build

```

_Note_: Don't remove the `.d.ts` files located in the `dist` folder. Those are not auto-generated.

## Device Authorization Flow

This custom version of the library supports Device Authorization Flow through a
new adapter, `device`, and adds two callbacks:

- `onDeviceOpenUrl(url)`: to be called if the client is able to display the
  resource another way (for example, by relaying to a different application,
  etc.). If no callback is provided, `window.open` will be used.

- `onDeviceDisplayURL(info)`: to be called when verification uri are available.
  If no callback is provided, `onDeviceOpenUrl(info.verification_uri_complete)`
  will be used.

## Errors

In addition to the original error handling provided by keycloak-js, this modified version of the library has the following error:

When a user is prompted a browser to authenticate, if the browser is closed and the user is not authenticated at the end, the callback `onAuthError` is called with parameters:

```
{
  error: 'NotAuthenticated',
  error_description: 'User not authenticated',
}
```
