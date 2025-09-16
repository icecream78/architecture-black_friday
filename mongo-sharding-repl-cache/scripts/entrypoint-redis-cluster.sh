#!/bin/bash
set -e

echo 'Creating Redis cluster with 3 shards (masters only)...'
echo 'yes' | redis-cli --cluster create redis-shard-1:6379 redis-shard-2:6379 redis-shard-3:6379 --cluster-replicas 0
echo 'Redis cluster initialization completed!'
echo 'Cluster status:'
redis-cli --cluster check redis-shard-1:6379