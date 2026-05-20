#!/bin/bash

chmod +x

#!/bin/bash

echo "===== INICIANDO INFRAESTRUTURA COMO CÓDIGO ====="

# Atualiza sistema (opcional, mas comum em IaC)
apt update -y

# =========================
# CRIAÇÃO DE GRUPOS
# =========================
groupadd adm
groupadd dev
groupadd ti

# =========================
# CRIAÇÃO DE USUÁRIOS
# =========================
useradd -m -s /bin/bash carlos
useradd -m -s /bin/bash maria
useradd -m -s /bin/bash joao
useradd -m -s /bin/bash ana

# =========================
# DEFINIÇÃO DE SENHAS PADRÃO
# =========================
echo "carlos:123" | chpasswd
echo "maria:123" | chpasswd
echo "joao:123" | chpasswd
echo "ana:123" | chpasswd

# =========================
# ADICIONAR USUÁRIOS A GRUPOS
# =========================
usermod -aG adm carlos
usermod -aG dev maria
usermod -aG ti joao
usermod -aG dev ana

# =========================
# CRIAÇÃO DE DIRETÓRIOS
# =========================
mkdir -p /empresa/publico
mkdir -p /empresa/adm
mkdir -p /empresa/dev
mkdir -p /empresa/ti

# =========================
# PERMISSÕES
# =========================
chmod 777 /empresa/publico
chmod 770 /empresa/adm
chmod 770 /empresa/dev
chmod 770 /empresa/ti

# =========================
# DONOS DOS DIRETÓRIOS
# =========================
chown root:adm /empresa/adm
chown root:dev /empresa/dev
chown root:ti /empresa/ti

echo "===== INFRAESTRUTURA CRIADA COM SUCESSO ====="