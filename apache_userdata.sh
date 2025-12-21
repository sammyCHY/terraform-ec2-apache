#!/bin/bash
apt update -y
apt install -y apache2

systemctl start apache2
systemctl enable apache2

# Overwrite the default page
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Terraform Apache Server</title>
</head>
<body>
  <h1>Hello World from Terraform DevOps Learning!</h1>
  <p>Hostname: $(hostname -f)</p>
</body>
</html>
EOF
