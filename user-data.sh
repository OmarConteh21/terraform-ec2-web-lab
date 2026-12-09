#!/bin/bash
set -e

dnf install -y httpd

cat > /var/www/html/index.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Terraform EC2 Lab</title>
</head>
<body>
  <h1>Omar's Terraform Lab</h1>
  <p>This page is served by Apache on an EC2 instance.</p>
</body>
</html>
HTML

systemctl enable --now httpd