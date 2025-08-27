java 21
mysql 5.7.44

# Run
linix
```sh
./mvnw.cmd spring-boot:run
```
macos
```sh
./mvnw spring-boot:run
```

# Windows 服务
```
bin\app.bat start
bin\app.bat stop
bin\app.bat status
```

# 编译jar
windows
```
.\mvnw.cmd clean package
```
macos
```
./mvnw clean package
```

# 部署
### 1. 先执行 sh bin/app.sh stop

### 2. 在替换 jar 包【通过下面命令】
scp -P 8517 target/app.tar.gz root@154.201.75.101:/root
scp -P 8517 target/app/app/lib/danaLive-0.0.1-SNAPSHOT.jar root@154.201.75.101:/root/app/lib
密码：PWJQ3brK5Vh4

ssh -p 8517 root@154.201.75.101
> 每次编译部署服务器只需要替换这个jar包就行了, 看 [README_p1.png](README_p1.png)

before
```
drwxr-xr-x 7 root root        100 Aug  3 22:56 ..
-rw-r--r-- 1  501 games 108193753 Aug  3 22:56 danaLive-0.0.1-SNAPSHOT.jar
```
after
```
drwxr-xr-x 7 root root        100 Aug  3 22:56 ..
-rw-r--r-- 1  501 games 108205480 Aug  4 13:53 danaLive-0.0.1-SNAPSHOT.jar
```
### 3. 执行 sh bin/app.sh start 

### 4. 如果出现无法访问可能是防火墙没设置
执行
```
sudo firewall-cmd --add-port=8081/tcp --permanent
sudo firewall-cmd --reload
```

# doc
http://localhost:8080/swagger-ui/index.html#/
