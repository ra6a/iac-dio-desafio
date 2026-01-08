#!/bin/bash

if [ "$EUID" -ne 0 ]; then
  echo "Execute este script como root."
  exit 1
fi

echo "Iniciando provisionamento..."

for user in carlos maria joao debora sebastiana roberto josefina amanda rogerio; do
  userdel -r $user 2>/dev/null
done

groupdel GRP_ADM 2>/dev/null
groupdel GRP_VEN 2>/dev/null
groupdel GRP_SEC 2>/dev/null

rm -rf /publico /adm /ven /sec

echo "Criando diretórios..."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Criando grupos de usuários..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Criando usuários..."

useradd carlos     -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM
useradd maria      -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM
useradd joao       -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM

useradd debora     -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN
useradd sebastiana -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN
useradd roberto    -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN

useradd josefina   -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC
useradd amanda     -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC
useradd rogerio    -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC

echo "Definindo permissões..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec
chown root:root /publico

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "Provisionamento finalizado."
