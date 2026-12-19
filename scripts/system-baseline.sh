#!/bin/bash

echo "Date: $(date)"
date 
cal
cal_2026

echo ""

echo "--- System Info ---"
hostname
uname -a
uptime
cat /etc/os-release
echo ""

echo "--- CPU & Memory ---"
nproc
free -h
top
lscpu
echo ""

echo "--- Disk Usage ---"
#maching language 
df 
# human readable format
df -h
echo ""

echo "--- Network Info ---"
ip addr show
ip a
ss -tln
echo ""

echo "--- directories ---"
ls -l /
pwd 
cd
cd ..
cd ../..
whoami
usr
ls -l /usr
ls -la
ls -r
ls -a
ls *.txt
echo ""

echo "--- Environment Variables ---"
env
echo ""

echo "--- files ---"
ls -l /etc/passwd
ls -l /etc/group
ls -l /etc/shadow 
touch testfile.txt
ls -l testfile.txt
file testfile.txt
mv testfile.txt testfile2.txt
ls -l testfile2.txt
mkdir testdir
ls -l testdir
mkdir testdir1 testdir2 testdir3
ls -l testdir1 testdir2 testdir3
cp testfile2.txt testdir1/
ls -l testdir1/testfile2.txt
rm testfile2.txt
rm -r testdir1 testdir2 testdir3
rm *testfile2.txt
cp file?.txt backup/
rm [0-9]*.txt
rm [0-9]*.log
file[!1-5].txt
cat*
*
g*
g*.txt
# file begining with a, b, or c and ending with .txt
[abc]*.txt
#nano.filename.txt
nano testfile.txt
echo ""

echo "--- Permissions ---"
ls -l /etc/passwd
ls -l /etc/group
ls -l /etc/shadow
chmod 24 testfile.txt
ls -l testfile.txt
echo ""

echo "--- sudo root ---"
su -
sudo -i
#ctrl + d (root exit )
echo ""

