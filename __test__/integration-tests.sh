#!/usr/bin/env bash
set -euo pipefail

IMAGE="cpr-integration-tests:latest"
ARG1=${1:-}

if [[ "$(docker images -q $IMAGE 2> /dev/null)" == "" || $ARG1 == "build" ]]; then
    echo "Building Docker image $IMAGE ..."

    cat > Dockerfile << EOF
FROM node:20-alpine
RUN apk --no-cache add git git-daemon
<<<<<<< 9a16b64980b52c5f001de717616e414cd8608cfa
RUN npm install jest@29.7.0 jest-environment-jsdom@30.3.0 --global
=======
RUN npm install jest@30 jest-environment-jsdom@30 --global
>>>>>>> 669701e8b526af7e05f062a3d47dc93b305c3c74
WORKDIR /cpr
COPY __test__/entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
EOF

    docker build --no-cache -t $IMAGE .
    rm Dockerfile
fi

docker run -v $PWD:/cpr $IMAGE
