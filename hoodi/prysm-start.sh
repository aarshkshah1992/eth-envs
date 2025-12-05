#! /usr/bin/env bash
set -e
#export GOTRACEBACK=crash

HERE=$PWD
ENVRUN=/var/lib/eth/hoodi
PRYSMSRC=$HOME/src/prysmaticlabs/prysm
PRYSMRUN=$ENVRUN/prysm
PANDA=$HOME/src/eth-clients/hoodi/metadata
CPURL=https://checkpoint-sync.hoodi.ethpandaops.io

# prysm will automatically make the directory, but not before the logger fails to init the log file.
# so manually make the dir for clean logging.
mkdir -p $PRYSMRUN

pushd $PRYSMSRC

bazel build //cmd/beacon-chain -c dbg

CPFLAGS=""
if [ "$1" != "genesis" ]; then
	CPFLAGS="--checkpoint-sync-url=${CPURL} --genesis-beacon-api-url=${CPURL} --enable-experimental-backfill"
fi

$PRYSMSRC/bazel-bin/cmd/beacon-chain/beacon-chain_/beacon-chain ${CPFLAGS} \
--hoodi \
--genesis-state=${PANDA}/genesis.ssz \
--verbosity=debug \
--execution-endpoint=http://localhost:8551 \
--datadir=${PRYSMRUN} \
--grpc-max-msg-size=65568081 \
--jwt-secret=${HERE}/jwt.hex \
--accept-terms-of-use \
--pprof \
--blob-storage-layout=by-epoch \
--backfill-oldest-slot=0 \
--blob-retention-epochs=4294967296 \
--log-file=${PRYSMRUN}/beacon.log


popd


