#!/bin/bash
GITHUB_USERNAME=heitor-sales
GITHUB_EMAIL=salesheitor01@gmail.com

# CORREÇÃO 1: Mudamos de 'payment' para 'order'
SERVICE_NAME=order
RELEASE_VERSION=v1.0.0

echo "Instalando plugins..."
# CORREÇÃO 2: Adicionamos a instalação do plugin gRPC que faltava
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest

# Configura o PATH para a sessão atual (evita o erro do .bashrc)
export PATH="$PATH:$(go env GOPATH)/bin"

echo "Gerando código Go para o serviço: ${SERVICE_NAME}"

# Garante que a pasta de destino existe
mkdir -p golang/${SERVICE_NAME}

# Gera os arquivos
protoc --go_out=./golang/${SERVICE_NAME} \
  --go_opt=paths=source_relative \
  --go-grpc_out=./golang/${SERVICE_NAME} \
  --go-grpc_opt=paths=source_relative \
 ./${SERVICE_NAME}/*.proto

echo "Arquivos gerados com sucesso:"
ls -al ./golang/${SERVICE_NAME}

# Inicializa o módulo Go
cd golang/${SERVICE_NAME}
go mod init \
  github.com/${GITHUB_USERNAME}/microservices-proto/golang/${SERVICE_NAME} || true
go mod tidy || true

echo "Script finalizado."