# rVAULT

rVAULT is a simple password manager made in Java. It comes with a desktop application made with JavaFX and a RMI (Remote Method Invocation) server.

## Getting started

Recommended Java version: 17

```bash
$ java --version
openjdk 17.0.14 2025-01-21
OpenJDK Runtime Environment (build 17.0.14+7)
OpenJDK 64-Bit Server VM (build 17.0.14+7, mixed mode, sharing)
```

## Desktop GUI

Using `java`:

```bash
$ wget 'https://download2.gluonhq.com/openjfx/17.0.14/openjfx-17.0.14_linux-x64_bin-sdk.zip'
$ unzip openjfx-17.0.14_linux-x64_bin-sdk.zip
$ java -jar --module-path javafx-sdk-17.0.14/lib/ --add-modules javafx.controls rVAULT_desktop.jar
```

## RMI Server

Using `java`:

```bash
$ java -jar rVAULT_server.jar
RMI server is running on port 1099
```

Using `docker`:

```bash
$ sudo docker build . -t rvault_server
$ sudo docker run --rm -p 80:80 -p 1099:1099 -p 1100:1100 rvault_server
```
