#!/bin/bash

APP_NAME=danaLive-0.0.1-SNAPSHOT
BASE_DIR=$(cd $(dirname $0)/.. && pwd)
JAR_PATH=$BASE_DIR/lib/${APP_NAME}.jar
CONF_PATH=$BASE_DIR/conf/application.yml
LOG_DIR=$BASE_DIR/log
PID_FILE=$BASE_DIR/app.pid

start() {
  if [ -f $PID_FILE ] && kill -0 $(cat $PID_FILE) 2>/dev/null; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $APP_NAME is already running." | tee -a $LOG_DIR/app.log
    exit 1
  fi
  mkdir -p $LOG_DIR
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] Starting $APP_NAME..." | tee -a $LOG_DIR/app.log
  nohup java -Dlogging.config=$BASE_DIR/conf/logback-spring.xml -jar $JAR_PATH --spring.config.location=$CONF_PATH >> $LOG_DIR/app.log 2>&1 &
  echo $! > $PID_FILE
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $APP_NAME started. PID: $(cat $PID_FILE)" | tee -a $LOG_DIR/app.log
}

stop() {
  if [ -f $PID_FILE ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Stopping $APP_NAME..." | tee -a $LOG_DIR/app.log
    kill $(cat $PID_FILE)
    rm -f $PID_FILE
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $APP_NAME stopped." | tee -a $LOG_DIR/app.log
  else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $APP_NAME is not running." | tee -a $LOG_DIR/app.log
  fi
}

status() {
  if [ -f $PID_FILE ] && kill -0 $(cat $PID_FILE) 2>/dev/null; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $APP_NAME is running. PID: $(cat $PID_FILE)" | tee -a $LOG_DIR/app.log
  else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $APP_NAME is not running." | tee -a $LOG_DIR/app.log
  fi
}

case "$1" in
  start) start ;;
  stop) stop ;;
  status) status ;;
  *) echo "Usage: $0 {start|stop|status}" ;;
esac 