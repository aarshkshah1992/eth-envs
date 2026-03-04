#! /usr/bin/env bash
#

ENVRUN=/var/lib/eth/blob-devnet-0
ETHENVS=$HOME/src/kasey/eth-envs/blob-devnet-0
GETH=$HOME/src/ethereum/go-ethereum/build/bin/geth
PANDA=$HOME/src/ethpandaops/blob-devnets/network-configs/devnet-0/metadata
NETWORKID=7073034301

mkdir -p $ENVRUN

$GETH init --datadir $ENVRUN/geth $PANDA/genesis.json

$GETH \
	--http \
	--http.api eth,net,engine,admin,web3,debug \
	--authrpc.vhosts=* \
        --networkid=$NETWORKID \
	--authrpc.jwtsecret=$ETHENVS/jwt.hex \
	--syncmode=full \
	--datadir ${ENVRUN}/geth \
	--bootnodes `cat $PANDA/bootstrap_nodes.txt | tr -s '\n' ', '`
