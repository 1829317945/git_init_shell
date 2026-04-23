#!/bin/bash
read -t 10 -p "Please enter your name: " name
if [ -z "$name" ];then 
name=Guest
fi
echo "Hello,$name,Welcome,have a good day!"
correct_password="070830"
max_attempts=3
attempts=0
while [ $attempts -lt $max_attempts ];do
((attempts++))
read -s -p  "Please enter your password($attempts/$max_attempts)" password
if [[ "$password" == "$correct_password" ]];then
echo -e "Correct,Let's go!"
break

else
remaining=$(($max_attempts - attempts))
if [ $remaining -gt 0 ];then
echo "[Wrong],you have only $remaining chances"
else
echo "Your acount is locked!"
exit 1
fi
fi
done

# 获取当前目录的名称作为本地仓库名
REPO_NAME=$(basename "$(pwd)")

# 初始化为本地仓库并与远程关联
git_auto_init(){
if [ -d ".git" ];then
echo "Error:This is already a git repo"
return 1
fi
echo "--- Local Init: $REPO_NAME ---"
git init
echo "----Creating remote repository on GitHub..."
gh repo create "$REPO_NAME" --public --source=. --remote=origin
if [ $? -ne 0 ];then 
echo "Error: Failed to create remote repo"
return 1
fi
echo "Successfully created and linked the remote!"

# 可选：进行首次提交
    read -p -n 1 "是否进行首次提交并推送到 main 分支? (y/n): " confirm
echo ""
    if [[ "${confirm,,}" == "y" ]]; then

# 确保有东西可以提交
    if [ -z "$(ls -A | grep -v '.git')"];then
echo "# $REPO_NAME" > README.md
    fi
        git add .
        git commit -m "Initial commit"
        git branch -M main
        git push -u origin main
    
else
echo "Operation is cancelled!"
}
git_auto_init
