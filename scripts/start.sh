#!/bin/bash
APP_DIR=/home/ec2-user/app

# EC2에 있는 .env에서 환경변수 로드
if [ -f $APP_DIR/.env ]; then
  export $(cat $APP_DIR/.env | xargs)
fi

JAR=$(ls $APP_DIR/*.jar | grep -v plain | head -n 1)
echo "Starting application: $JAR"
nohup java -jar $JAR > $APP_DIR/app.log 2>&1 &