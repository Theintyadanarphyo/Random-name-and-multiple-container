# Random Name and Multiple Containers

## プロジェクト概要

TerraformとDockerを使用して、複数のNode-REDコンテナを自動構築するプロジェクトです。

TerraformのDocker Providerを通じてDocker Engineと連携し、Node-REDのDockerイメージの取得、コンテナの作成・管理、ポート設定を行います。

また、Random Providerを使用してランダムな文字列を生成し、各コンテナ名に追加します。

Terraformの`count`、`count.index`、`join()`、`for` expressionを使用して、複数のコンテナを効率的に管理します。

---

## Project Overview

This project uses Terraform and Docker to automatically create multiple Node-RED containers.

The Docker Provider connects Terraform to Docker Engine to pull the Node-RED image, create containers, and configure port mappings.

The Random Provider generates random strings that are added to the container names.

Terraform features such as `count`, `count.index`, `join()`, and `for` expressions are used to manage multiple containers and display their information.

---

## Project Architecture

```
flowchart TB
    A["Ubuntu Server"] --> B["Terraform"]

    B --> C["Random Provider"]
    B --> D["Docker Provider"]

    C --> E["Random String"]
    E --> F["Random Suffix"]

    D --> G["Docker Engine"]
    G --> H["Node-RED Image<br/>nodered/node-red:latest"]

    F --> I["Container Name Generation"]
    H --> J["Docker Containers"]
    I --> J

    J --> K["Container 1<br/>orange-xxxx<br/>Host Port: 1880"]
    J --> L["Container 2<br/>orange-xxxx<br/>Host Port: 1881"]

    K --> M["Terraform Output"]
    L --> M

    M --> N["Container Name<br/>IP Address<br/>External Port"]
```

---

## Example Output

```text
container_information = [
  "orange-ywa8->172.17.0.2->1880",
  "orange-xl3e->172.17.0.3->1881"
]