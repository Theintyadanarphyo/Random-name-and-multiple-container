# Random Name and Multiple Containers

## プロジェクト概要

TerraformとDockerを使用して、複数のNode-REDコンテナを自動構築するローカルIaCプロジェクトです。

`hashicorp/random` プロバイダで4文字のランダム文字列を生成し、`var.container_names`（ベース名）に付与してコンテナ名の重複を防ぎます。`kreuzwerker/docker`（v4.7.0）プロバイダ経由で `/var/run/docker.sock` に接続し、Node-REDイメージ（`nodered/node-red:latest`）の取得、複数コンテナの作成、外部ポート（`1880 + count.index`）の割り当てを行います。

また、`count`、`count.index`、`join()`、`for` 式、および `try()` による安全な出力整形を使って、リソース作成と一覧出力（`name->ip->external_port`）を行います。

---

## Project Overview

This is a local Infrastructure-as-Code (IaC) project that uses Terraform and Docker to provision multiple Node-RED containers.

The `random` provider generates 4-character strings appended to `var.container_names` to avoid naming collisions. Through `kreuzwerker/docker` (`4.7.0`) over `/var/run/docker.sock`, Terraform pulls `nodered/node-red:latest`, creates `container_count` instances, and maps sequential external ports starting at `1880`.

It uses `count`, `count.index`, `join()`, `for` expressions, and `try()` guards to manage resources and output a summary (`name->ip->external_port`).

---

## Project Architecture

```mermaid
%%{init: {'flowchart': {'curve': 'stepBefore'}}}%%
flowchart TB
    HOST["Ubuntu Server"] --> TF["Terraform"]

    TF --> RPROV["Random Provider"]
    TF --> DPROV["Docker Provider<br/>(/var/run/docker.sock)"]

    RPROV --> RSTR["random_string<br/>(length = 4)"]
    DPROV --> DENG["Docker Engine"]
    DENG --> IMG["docker_image.apple<br/>(nodered/node-red:latest)"]

    RSTR --> CONT["docker_container.orange"]
    IMG --> CONT

    CONT --> C1["Container 1<br/>orange-xxxx<br/>Port 1880:1880"]
    CONT --> C2["Container 2<br/>orange-xxxx<br/>Port 1881:1880"]

    C1 --> OUT["Terraform Output<br/>(name -> ip -> external_port)"]
    C2 --> OUT

## Output Example

After running `terraform apply`, Terraform displays the container details in the format `<name>-><ip_address>-><external_port>`:

container_information = [
  "orange-xl3e->172.17.0.2->1880",
  "orange-w47n->172.17.0.3->1881",
]