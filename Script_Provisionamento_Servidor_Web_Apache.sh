# Script: Provisionamento de Servidor Web Apache

#!/bin/bash

# Atualizar repositórios
apt update -y && apt upgrade -y

# Instalar Apache
apt install apache2 -y

# Habilitar e iniciar o serviço Apache
systemctl enable apache2
systemctl start apache2

# Verificar status do serviço
systemctl status apache2

# Criar diretório padrão (caso não exista)
mkdir -p /var/www/html

# Remover página padrão
rm -f /var/www/html/index.html

# Criar página web personalizada
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Servidor Apache - Linux</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            text-align: center;
            margin-top: 100px;
        }
        h1 {
            color: #2c3e50;
        }
        p {
            color: #555;
        }
        .box {
            background: white;
            padding: 30px;
            border-radius: 10px;
            display: inline-block;
            box-shadow: 0px 0px 10px #ccc;
        }
    </style>
</head>
<body>
    <div class="box">
        <h1>Servidor Apache Instalado com Sucesso!</h1>
        <p>Esta página foi provisionada automaticamente via script Shell.</p>
        <p>Sistema Linux Ubuntu com Apache funcionando corretamente.</p>
    </div>
</body>
</html>
EOF

# Ajustar permissões
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

# Reiniciar Apache para aplicar mudanças
systemctl restart apache2

echo "Servidor Web Apache instalado e configurado com sucesso!"