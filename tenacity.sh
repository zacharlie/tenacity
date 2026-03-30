#!/usr/bin/env bash

tenacity() {
  if "$@"; then
    return 0
  else
    tenacity "$@"
  fi
}
