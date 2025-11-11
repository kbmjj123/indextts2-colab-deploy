# GitHub 仓库创建与管理指南

本指南将教你如何将这些文件上传到 GitHub 并进行版本管理。

---

## 📋 前置准备

1. **注册 GitHub 账号**（如果还没有）
   - 访问 [github.com](https://github.com)
   - 点击 Sign up 注册账号

2. **安装 Git**（如果还没有）
   - Windows: 下载 [Git for Windows](https://git-scm.com/download/win)
   - Mac: `brew install git` 或从官网下载
   - Linux: `sudo apt-get install git` (Ubuntu/Debian)

3. **配置 Git**（首次使用）
   ```bash
   git config --global user.name "你的名字"
   git config --global user.email "你的邮箱@example.com"
   ```

---

## 🚀 方式一：在 GitHub 网页创建（推荐新手）

### 步骤 1: 创建仓库

1. 登录 GitHub
2. 点击右上角 `+` → `New repository`
3. 填写信息：
   - **Repository name**: `indextts2-colab-deploy`（或其他名字）
   - **Description**: `IndexTTS2 Google Colab 快速部署工具`
   - **Public** 或 **Private**（选择公开或私有）
   - ✅ 勾选 `Add a README file`（可选，稍后会覆盖）
   - **Add .gitignore**: 选择 `Python`
   - **Choose a license**: 选择 `MIT License`
4. 点击 `Create repository`

### 步骤 2: 上传文件

#### 方法 A: 通过网页上传（最简单）

1. 在仓库页面点击 `Add file` → `Upload files`
2. 拖拽或选择以下文件：
   - `IndexTTS2_Colab_Setup.ipynb`
   - `setup_indextts2.py`
   - `使用说明.md`
   - `README.md`（覆盖自动生成的）
3. 在底部填写提交信息：`Initial commit`
4. 点击 `Commit changes`

#### 方法 B: 使用 Git 命令（推荐）

```bash
# 1. 克隆刚创建的空仓库
git clone https://github.com/你的用户名/indextts2-colab-deploy.git
cd indextts2-colab-deploy

# 2. 复制所有文件到这个目录
# 将下载的文件复制到这里

# 3. 添加文件到 Git
git add .

# 4. 提交更改
git commit -m "Initial commit: 添加 IndexTTS2 Colab 部署工具"

# 5. 推送到 GitHub
git push origin main
```

---

## 💻 方式二：从本地创建（适合有经验的用户）

### 步骤 1: 初始化本地仓库

```bash
# 1. 进入项目目录
cd /path/to/your/project

# 2. 初始化 Git 仓库
git init

# 3. 添加所有文件
git add .

# 4. 提交
git commit -m "Initial commit: 添加 IndexTTS2 Colab 部署工具"
```

### 步骤 2: 创建 GitHub 仓库

1. 在 GitHub 上创建新仓库（**不要**添加 README、.gitignore 或 license）
2. 复制仓库 URL，例如：`https://github.com/你的用户名/仓库名.git`

### 步骤 3: 关联并推送

```bash
# 1. 添加远程仓库
git remote add origin https://github.com/你的用户名/仓库名.git

# 2. 推送到 GitHub
git branch -M main
git push -u origin main
```

---

## 📝 日常使用 Git 命令

### 修改文件后更新到 GitHub

```bash
# 1. 查看修改的文件
git status

# 2. 添加修改的文件
git add .                           # 添加所有修改
# 或
git add 文件名.ipynb                # 添加特定文件

# 3. 提交更改
git commit -m "描述你做了什么修改"

# 4. 推送到 GitHub
git push
```

### 查看提交历史

```bash
git log
git log --oneline  # 简洁版本
```

### 撤销修改

```bash
# 撤销未提交的修改
git checkout -- 文件名

# 撤销已添加但未提交的文件
git reset HEAD 文件名

# 回退到上一个提交
git reset --hard HEAD^
```

### 创建和切换分支

```bash
# 创建新分支
git branch 新功能分支名

# 切换分支
git checkout 新功能分支名

# 创建并切换（一步完成）
git checkout -b 新功能分支名

# 合并分支到 main
git checkout main
git merge 新功能分支名
```

---

## 🔗 在 Colab 中使用 GitHub 仓库

### 方法 1: 直接打开（最简单）

在浏览器中访问：
```
https://colab.research.google.com/github/你的用户名/仓库名/blob/main/IndexTTS2_Colab_Setup.ipynb
```

或在 README.md 中添加徽章：
```markdown
[![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/你的用户名/仓库名/blob/main/IndexTTS2_Colab_Setup.ipynb)
```

### 方法 2: 在 Colab 中克隆仓库

在 Colab 的代码单元格中运行：

```python
# 克隆你的仓库
!git clone https://github.com/你的用户名/仓库名.git
%cd 仓库名

# 如果有更新，拉取最新代码
!git pull
```

### 方法 3: 从 Colab 提交更改回 GitHub

```python
# 配置 Git（只需一次）
!git config --global user.name "你的名字"
!git config --global user.email "你的邮箱"

# 提交更改
!git add .
!git commit -m "从 Colab 更新"

# 推送（需要 token）
!git push
```

**注意**：推送需要 GitHub Personal Access Token，不建议在 Colab 中频繁推送。

---

## 🔐 使用 Personal Access Token (PAT)

如果需要在命令行推送代码，需要创建 PAT：

1. 访问 [GitHub Settings → Developer settings → Personal access tokens](https://github.com/settings/tokens)
2. 点击 `Generate new token (classic)`
3. 设置权限：
   - ✅ `repo`（完整仓库访问权限）
4. 生成并**保存 token**（只显示一次！）
5. 使用 token 代替密码：
   ```bash
   git clone https://github.com/你的用户名/仓库名.git
   # 用户名：你的GitHub用户名
   # 密码：粘贴你的 token
   ```

### 保存凭据（避免每次输入）

```bash
# 缓存凭据 1 小时
git config --global credential.helper cache

# 永久保存（谨慎使用）
git config --global credential.helper store
```

---

## 🎯 推荐的 Git 工作流

### 基础工作流（适合个人项目）

```
修改文件 → git add → git commit → git push
```

### 功能分支工作流（适合多人协作）

```bash
# 1. 创建功能分支
git checkout -b feature/新功能

# 2. 在分支上开发和提交
git add .
git commit -m "添加新功能"

# 3. 推送分支到 GitHub
git push origin feature/新功能

# 4. 在 GitHub 上创建 Pull Request

# 5. 合并后删除分支
git checkout main
git pull
git branch -d feature/新功能
```

---

## 📚 .gitignore 说明

已为你创建好 `.gitignore` 文件，自动排除：

- ✅ Python 缓存文件（`__pycache__`、`*.pyc`）
- ✅ 虚拟环境（`venv/`、`.env`）
- ✅ Jupyter 检查点（`.ipynb_checkpoints`）
- ✅ 模型文件（太大，不要上传）
- ✅ 生成的音频（`*.wav`、`*.mp3`）
- ✅ IDE 配置（`.vscode`、`.idea`）

**重要**：不要把模型文件（几个GB）推送到 GitHub！它们应该在 Google Drive 中。

---

## 🔄 保持仓库更新

### 从 GitHub 拉取最新代码

```bash
git pull origin main
```

### 查看远程仓库状态

```bash
git remote -v
git fetch origin
git status
```

---

## 📖 Git 学习资源

- [GitHub 官方文档（中文）](https://docs.github.com/cn)
- [Git 简明指南](https://rogerdudler.github.io/git-guide/index.zh.html)
- [廖雪峰的 Git 教程](https://www.liaoxuefeng.com/wiki/896043488029600)
- [Pro Git 书籍（中文版）](https://git-scm.com/book/zh/v2)

---

## ⚠️ 常见问题

### Q: 推送时提示 "Permission denied"

**A**: 需要配置 Personal Access Token，参见上面的 PAT 配置部分。

### Q: 文件太大无法推送

**A**: GitHub 单个文件限制 100MB。模型文件不要推送，使用 `.gitignore` 排除。

### Q: 如何撤销已经推送的提交？

**A**: 
```bash
# 撤销最近一次提交（本地和远程）
git reset --hard HEAD^
git push origin main --force  # 谨慎使用！
```

### Q: 合并冲突怎么办？

**A**: 
```bash
# 1. 手动编辑冲突文件
# 2. 标记为已解决
git add 冲突文件
# 3. 完成合并
git commit
```

---

## ✅ 完成检查清单

- [ ] GitHub 账号已创建
- [ ] Git 已安装并配置
- [ ] 仓库已创建
- [ ] 所有文件已上传
- [ ] README.md 中的用户名/仓库名已替换
- [ ] Colab 徽章链接已测试
- [ ] .gitignore 工作正常
- [ ] 可以正常 push 和 pull

---

**恭喜！🎉 你的 GitHub 仓库已设置完成！**

现在你可以：
- ✅ 随时修改和提交代码
- ✅ 在任何地方访问你的项目
- ✅ 直接从 Colab 使用 GitHub 仓库
- ✅ 与他人分享你的工具
