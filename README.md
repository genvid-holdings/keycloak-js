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

## Test with tnr-library

Copy the entire `keycloak-js` folder after building the files and paste in the `tnr-library -> node_modules -> @genvid/keycloak-js` location. Follow the build process of `tnr-library` and test locally with demo-app.
