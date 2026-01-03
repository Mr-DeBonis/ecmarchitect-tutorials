#!/bin/sh

export COMPOSE_FILE_PATH="${PWD}/target/classes/docker/docker-compose.yml"

if [ -z "${M2_HOME}" ]; then
  export MVN_EXEC="mvn"
else
  export MVN_EXEC="${M2_HOME}/bin/mvn"
fi

start() {
    docker volume create ecmarchitect-tutorials-acs-volume
    docker volume create ecmarchitect-tutorials-db-volume
    docker volume create ecmarchitect-tutorials-ass-volume
    docker compose -f "$COMPOSE_FILE_PATH" up --build -d
}

start_share() {
    docker compose -f "$COMPOSE_FILE_PATH" up --build -d ecmarchitect-tutorials-share
}

start_acs() {
    docker compose -f "$COMPOSE_FILE_PATH" up --build -d ecmarchitect-tutorials-acs
}

down() {
    if [ -f "$COMPOSE_FILE_PATH" ]; then
        docker compose -f "$COMPOSE_FILE_PATH" down
    fi
}

purge() {
    docker volume rm -f ecmarchitect-tutorials-acs-volume
    docker volume rm -f ecmarchitect-tutorials-db-volume
    docker volume rm -f ecmarchitect-tutorials-ass-volume
}

build() {
    $MVN_EXEC clean package
}

build_share() {
    docker compose -f "$COMPOSE_FILE_PATH" kill ecmarchitect-tutorials-share
    yes | docker compose -f "$COMPOSE_FILE_PATH" rm -f ecmarchitect-tutorials-share
    $MVN_EXEC clean package -pl ecmarchitect-tutorials-share,ecmarchitect-tutorials-share-docker
}

build_acs() {
    docker compose -f "$COMPOSE_FILE_PATH" kill ecmarchitect-tutorials-acs
    yes | docker compose -f "$COMPOSE_FILE_PATH" rm -f ecmarchitect-tutorials-acs
    $MVN_EXEC clean package -pl ecmarchitect-tutorials-integration-tests,ecmarchitect-tutorials-platform,ecmarchitect-tutorials-platform-docker
}

tail() {
    docker compose -f "$COMPOSE_FILE_PATH" logs -f
}

tail_all() {
    docker compose -f "$COMPOSE_FILE_PATH" logs --tail="all"
}

prepare_test() {
    $MVN_EXEC verify -DskipTests=true -pl ecmarchitect-tutorials-platform,ecmarchitect-tutorials-integration-tests,ecmarchitect-tutorials-platform-docker
}

test() {
    $MVN_EXEC verify -pl ecmarchitect-tutorials-platform,ecmarchitect-tutorials-integration-tests
}

case "$1" in
  build_start)
    down
    build
    start
    tail
    ;;
  build_start_it_supported)
    down
    build
    prepare_test
    start
    tail
    ;;
  start)
    start
    tail
    ;;
  stop)
    down
    ;;
  purge)
    down
    purge
    ;;
  tail)
    tail
    ;;
  reload_share)
    build_share
    start_share
    tail
    ;;
  reload_acs)
    build_acs
    start_acs
    tail
    ;;
  build_test)
    down
    build
    prepare_test
    start
    test
    tail_all
    down
    ;;
  test)
    test
    ;;
  *)
    echo "Usage: $0 {build_start|build_start_it_supported|start|stop|purge|tail|reload_share|reload_acs|build_test|test}"
esac