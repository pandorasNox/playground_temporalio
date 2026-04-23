#!/usr/bin/env bash

set -o errexit
set -o nounset
# set -o xtrace

if set +o | grep -F 'set +o pipefail' > /dev/null; then
  # shellcheck disable=SC3040
  set -o pipefail
fi

if set +o | grep -F 'set +o posix' > /dev/null; then
  # shellcheck disable=SC3040
  set -o posix
fi

# -----------------------------------------------------------------------------

#SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
SCRIPT_DIR=$(dirname "$0"); SCRIPT_DIR=$(eval "cd \"${SCRIPT_DIR}\" && pwd")
echo "SCRIPT_DIR: ${SCRIPT_DIR}"

# -----------------------------------------------------------------------------
# load .env file, if exists

# if ! test -f ".env"; then
#   echo ".env file expected but none found" 1>&2
#   exit 1
# fi

if test -f ".env"; then
  echo "loading .env file"
  set -o allexport;
  # shellcheck disable=SC1091 # 'shellcheck source=.env' won't work herre for us as .env won't be available in ci
  . "${SCRIPT_DIR}/../../.env"; #source file
  set +o allexport;
fi

# -----------------------------------------------------------------------------

func_up() {(
    docker compose up -d
)}

func_down() {(
    docker compose down -t 2
)}

func_cli() {(
    docker compose exec app sh
)}

# -----------------------------------------------------------------------------

__usage="
Usage: $(basename "$0") [OPTIONS]

Options:
  --help|-h         show help
  cli               start container + exec into
"

# -----------------------------------------------------------------------------

if [ -z "$*" ]
then
  echo "${__usage}"
else
    if [ "$1" == "--help" ] || [ "$1" == "-h" ]
    then
      echo "${__usage}"
      exit 0;
    fi

    if [ "$1" == "up" ]
    then
      func_up
      exit 0;
    fi

    if [ "$1" == "down" ]
    then
      func_down
      exit 0;
    fi

    if [ "$1" == "cli" ]
    then
      func_cli
      exit 0;
    fi
fi
