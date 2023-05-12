#!/bin/bash

# 0. Check the right location
if [[ ! -f "package.json" ]]; then
    echo "Error: package.json does not exist. You need to run this script in the project root directory"
    exit 1;
fi
# 1. Login to AWS
saml2aws login
# 2. Login to CodeArtifact on DATA_PROD OU
aws codeartifact login --tool npm --repository genvid --domain genvid --domain-owner 042370168969 --region us-west-2
# 3. Get token for CodeArtifact from AWS
export CODEARTIFACT_AUTH_TOKEN=`aws codeartifact get-authorization-token --domain genvid --domain-owner 042370168969 --region us-west-2 --query authorizationToken --output text`
# 4. Create and add needed condiguration into .npmrc
echo "@genvid:registry=https://genvid-042370168969.d.codeartifact.us-west-2.amazonaws.com/npm/genvid/
//genvid-042370168969.d.codeartifact.us-west-2.amazonaws.com/npm/genvid/:always-auth=true
//genvid-042370168969.d.codeartifact.us-west-2.amazonaws.com/npm/genvid/:_authToken=${CODEARTIFACT_AUTH_TOKEN}
registry=https://registry.npmjs.org/" >> .npmrc
# 5. Install keycloak-js and add it as a dependency
echo "Setup has been finished successfully."
echo "Installing keycloak-js..."
npm install @genvid/keycloak-js --save
echo "Done, Enjoy it!"