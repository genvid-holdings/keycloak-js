#!/bin/bash

# 1. Get token for CodeArtifact from AWS
export CODEARTIFACT_AUTH_TOKEN=`aws codeartifact get-authorization-token --domain genvid --domain-owner 042370168969 --region us-west-2 --query authorizationToken --output text`
# 2. Create and add needed condiguration into .npmrc
echo "@genvid:registry=https://genvid-042370168969.d.codeartifact.us-west-2.amazonaws.com/npm/genvid/
//genvid-042370168969.d.codeartifact.us-west-2.amazonaws.com/npm/genvid/:always-auth=true
//genvid-042370168969.d.codeartifact.us-west-2.amazonaws.com/npm/genvid/:_authToken=${CODEARTIFACT_AUTH_TOKEN}
registry=https://registry.npmjs.org/" > ~/.npmrc
