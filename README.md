# Keycloak JS

This repo is a fork of `keycloak-js` library published by Keycloak [here](https://github.com/keycloak/keycloak/tree/main/js/libs/keycloak-js).

We have an upstream branch `upstream-keycloak-js/release/21.0` for the original code, and the `main` branch contains the code modified by Genvid. The naming of the upstream branch is based on the version of the Keycloak sdk that's being used.

`keycloak-js` is the library needed to authenticate web or mobile apps. By default, it supports the
mobile apps built with Cordova, but, for Genvid needs we needed the support for Capacitor apps which the original one (v21.0.1) did not have.

In this repo, we added `capacitor-native` adapter to handle the authentication flow for the mobile apps built with Capacitor. The modified file is [here](https://bitbucket.org/genvidtech/keycloak-js/src/main/src/keycloak.js).

The documentation for Keycloak javascript adapters can be found in the [Keycloak documentation](https://www.keycloak.org/docs/latest/securing_apps/index.html#_javascript_adapter).
