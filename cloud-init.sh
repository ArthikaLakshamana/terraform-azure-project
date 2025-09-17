#!/bin/bash
apt update -y
apt install apache2 -y
systemctl enable apache2
systemctl start apache2

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Welcome</title>
</head>
<body>
  <h1>Welcome to custom web server!</h1>
  <p>This page is deployed via Terraform and cloud-init!</p>
</body>
</html>
EOF

