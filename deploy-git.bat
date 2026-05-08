@echo off
chcp 65001 >nul
echo.
echo ========================================
echo    二奢竞拍平台 - Git 自动部署脚本
echo ========================================
echo.

:: 配置信息
git config user.email "chinabaozhanbo@gmail.com"
git config user.name "chinabaozhanbo-ops"
set "REPO_URL=https://github.com/chinabaozhanbo-ops/trae.git"

:: 进入项目目录
cd /d "%~dp0"
echo [1/7] 当前目录: %cd%
echo.

:: 初始化 Git 仓库
echo [2/7] 初始化 Git 仓库...
git init
echo.

:: 添加所有文件
echo [3/7] 添加所有文件...
git add .
echo.

:: 提交代码
echo [4/7] 提交代码...
git commit -m "Auto deploy: 二奢竞拍平台商家管理后台"
echo.

:: 关联远程仓库
echo [5/7] 关联远程仓库...
git remote add origin %REPO_URL%
echo.

:: 推送到远程仓库
echo [6/7] 推送到远程仓库...
git push -u origin master
echo.

:: 完成提示
echo [7/7] 部署完成!
echo.
echo ========================================
echo    部署成功！代码已推送到 Git 仓库
echo ========================================
echo.
pause