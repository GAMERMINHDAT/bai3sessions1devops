#!/bin/bash
#Cập nhật hệ thống
echo "1.Cập nhật hệ thống..."
sudo apt-get update -y
sudo apt-get upgrade -y
#Cài đặt gói phần mềm
echo "2.Cài đặt các gói phần mềm..."
sudo apt-get install -y openjdk-17-jdk git curl
#Tạo group
echo "3.Tạo group quickbite..."
if ! getent group quickbite > /dev/null; then
sudo gruopadd quickbite
echo "Đã tạo group quickbite"
else
echo "Group quickbite đã tồn tại"
fi

#Tạo user
echo "4.Tạo user quickbite..."
if ! id -u quickbite > /dev/null 2>&1; then
sudo useradd -r -g quickbite -s /bin/false -c "QuickBite System User" quickbite
echo "Đã tạo user quickbite"
else
echo "User quickbite đã tồn tại"
fi

#Kiểm tra kết quả
echo ""
echo "==Kết quả kiểm tra=="
echo "Thông tin user quickbite"
id quickbite
echo ""
echo "Thông tin login shell"
getent passwd | grep quickbite
echo ""
echo "Thông tin group:"
getent group quickbite

echo ""
echo "==Cài đặt hoàn tất=="
echo "Kết thúc : $(date)"

