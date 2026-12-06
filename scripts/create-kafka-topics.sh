#!/bin/sh
# Creates the Kafka topics the services use. Safe to run more than once.
# Runs in the kafka_init compose service; KAFKA_BOOTSTRAP_SERVER defaults to the internal listener.
set -e

BOOTSTRAP_SERVER="${KAFKA_BOOTSTRAP_SERVER:-kafka:29092}"
KAFKA_TOPICS="${KAFKA_TOPICS_BIN:-/opt/kafka/bin/kafka-topics.sh}"

TOPICS="
product.created
product.updated
"

for topic in $TOPICS; do
  "$KAFKA_TOPICS" --bootstrap-server "$BOOTSTRAP_SERVER" \
    --create --if-not-exists \
    --topic "$topic" \
    --partitions 3 \
    --replication-factor 1
done
