#!/bin/bash

echo "Оновлення системи..."
sudo apt update && sudo apt upgrade -y

echo "Встановлення Chromium..."
sudo apt install -y chromium-browser

echo "Встановлення Okular..."
sudo apt install -y okular

echo "Встановлення VS Code..."


sudo apt install -y wget gpg
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
sudo install -o root -g root -m 644 packages.microsoft.gpg /usr/share/keyrings/
sudo sh -c 'echo "deb [arch=amd64 signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'

sudo apt update
sudo apt install -y code

echo "Готово Усі програми встановлені!"
