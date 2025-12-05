#! /usr/bin/env bash
#

HERE=$PWD
ENVRUN=/var/lib/eth/hoodi
ETHENVS=$HOME/src/kasey/eth-envs/hoodi
CFG=$HOME/src/eth-clients/hoodi/metadata
GETH=$HOME/src/ethereum/go-ethereum/build/bin/geth

mkdir -p $ENVRUN

$GETH init --datadir $ENVRUN/geth $CFG/genesis.json

$GETH \
	--hoodi \
	--http \
	--http.api eth,net,engine,admin,web3,debug \
	--http.corsdomain "*" \
	--authrpc.addr localhost \
	--authrpc.port 8551 \
	--authrpc.vhosts=* \
	--authrpc.jwtsecret=$HERE/jwt.hex \
	--syncmode=full \
	--datadir ${ENVRUN}/geth
