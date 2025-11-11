# IndexTTS2 Google Colab 快速部署工具

<div align="center">

![IndexTTS2](https://img.shields.io/badge/IndexTTS2-语音合成-blue)
![Google Colab](https://img.shields.io/badge/Google%20Colab-Ready-orange)
![License](https://img.shields.io/badge/license-MIT-green)

**一键在 Google Colab 免费 GPU 环境中部署 IndexTTS2 语音合成模型**

[快速开始](#快速开始) • [功能特性](#功能特性) • [使用文档](#使用文档) • [常见问题](#常见问题)

</div>

---

## 📖 简介

本项目提供了在 **Google Colab 免费 GPU 环境**中一键部署 [IndexTTS2](https://github.com/index-tts/index-tts) 语音合成模型的完整解决方案。

IndexTTS2 是由 Bilibili 开源的工业级零样本语音合成系统，支持：
- 🎤 **零样本音色克隆**：仅需 3-10 秒参考音频
- 😊 **情感表达控制**：支持多种情感和强度调节
- 🌏 **多语言支持**：中文、英文及中英混合
- ⚡ **高质量合成**：自然流畅的语音输出

### 为什么使用本项目？

- ✅ **零门槛部署**：无需本地 GPU，使用 Google Colab 免费资源
- ✅ **智能缓存**：模型自动保存到 Google Drive，只需下载一次
- ✅ **开箱即用**：提供完整的 Jupyter Notebook，包含多种使用示例
- ✅ **易于修改**：所有脚本开源，可根据需求自定义

---

## 🚀 快速开始

### 方式一：使用 Colab Notebook（推荐）

1. **点击下方按钮直接在 Colab 中打开：**

   [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/kbmjj123/indextts2-colab-deploy/blob/master/IndexTTS2_Colab_Setup.ipynb)

   > 👆 记得替换 `YOUR_USERNAME/YOUR_REPO_NAME` 为你的 GitHub 用户名和仓库名

2. **设置运行环境：**
   - 点击 `运行时 → 更改运行时类型`
   - 硬件加速器选择：**GPU**
   - 点击保存

3. **运行所有单元格：**
   - 点击 `运行时 → 全部运行`
   - 授权访问 Google Drive
   - 等待初始化完成（首次约 30 分钟）

4. **开始生成音频！** 🎉

### 方式二：手动上传到 Colab

1. 下载本仓库文件
2. 打开 [Google Colab](https://colab.research.google.com/)
3. 点击 `文件 → 上传笔记本`
4. 选择 `IndexTTS2_Colab_Setup.ipynb`
5. 按照 Notebook 中的步骤操作

---

## ✨ 功能特性

### 🎯 核心功能

- **音色克隆**：上传 3-10 秒参考音频，克隆任意说话人音色
- **情感控制**：支持 8 种基础情感（高兴、愤怒、悲伤、害怕等）
- **批量生成**：一次性生成多个音频文件
- **自定义音频**：支持上传自己的参考音频
- **实时预览**：在 Colab 中直接播放生成的音频

### 🛠️ 技术特性

- **智能缓存系统**：模型保存在 Google Drive，避免重复下载
- **FP16 优化**：半精度推理，节省显存
- **进度可视化**：清晰的进度条和状态提示
- **错误处理**：完善的异常处理和提示信息

### 📊 支持的生成模式

| 模式 | 说明 | 适用场景 |
|------|------|----------|
| 基础克隆 | 仅指定音色参考 | 快速生成、音色迁移 |
| 情感参考 | 音色 + 情感音频 | 需要特定情感表达 |
| 情感向量 | 精确控制 8 维情感 | 细粒度情感调节 |
| 自动情感 | 根据文本判断情感 | 自然对话、剧本朗读 |
| 分离控制 | 文本与情感分离 | 特殊情感需求 |

---

## 📁 项目结构

```
.
├── IndexTTS2_Colab_Setup.ipynb  # 主要的 Jupyter Notebook
├── setup_indextts2.py           # 自动化部署脚本
├── 使用说明.md                   # 详细使用文档
├── README.md                    # 本文件
├── .gitignore                   # Git 忽略规则
└── examples/                    # 示例文件夹（可选）
    └── example_config.yaml      # 配置示例
```

---

## 📚 使用文档

### 基础用法

```python
from indextts.infer_v2 import IndexTTS2

# 初始化模型
tts = IndexTTS2(
    cfg_path="checkpoints/config.yaml",
    model_dir="checkpoints",
    use_fp16=True
)

# 生成音频
tts.infer(
    spk_audio_prompt='examples/voice_01.wav',
    text="这是要合成的文本",
    output_path="output.wav"
)
```

### 进阶用法

#### 1. 添加情感控制

```python
tts.infer(
    spk_audio_prompt='examples/voice_07.wav',
    text="酒楼丧尽天良，开始借机竞拍房间",
    output_path="output.wav",
    emo_audio_prompt="examples/emo_sad.wav",  # 情感参考
    emo_alpha=0.9  # 情感强度
)
```

#### 2. 使用情感向量

```python
# 8维向量: [高兴, 愤怒, 悲伤, 害怕, 厌恶, 忧郁, 惊讶, 平静]
emotion = [0, 0, 0, 0, 0, 0, 0.45, 0]  # 惊讶

tts.infer(
    spk_audio_prompt='examples/voice_10.wav',
    text="哇塞！这个爆率也太高了！",
    output_path="output.wav",
    emo_vector=emotion
)
```

#### 3. 批量生成

```python
texts = ["文本1", "文本2", "文本3"]

for i, text in enumerate(texts, 1):
    tts.infer(
        spk_audio_prompt='examples/voice_01.wav',
        text=text,
        output_path=f"output_{i}.wav",
        verbose=False
    )
```

更多详细说明请查看 [使用说明.md](使用说明.md)

---

## ❓ 常见问题

<details>
<summary><b>Q: 首次运行需要多长时间？</b></summary>

首次运行需要下载约 5GB 的模型文件，耗时约 20-30 分钟（取决于网络速度）。但模型会保存到 Google Drive，之后只需几秒钟就能加载。
</details>

<details>
<summary><b>Q: Colab 免费版够用吗？</b></summary>

完全够用！IndexTTS2 在 T4 GPU 上运行流畅。使用 FP16 模式可以进一步降低显存占用。
</details>

<details>
<summary><b>Q: 生成的音频保存在哪里？</b></summary>

所有音频自动保存到 `Google Drive/MyDrive/IndexTTS2/` 目录下，不会因为 Colab 会话结束而丢失。
</details>

<details>
<summary><b>Q: 支持哪些语言？</b></summary>

主要支持中文（简体/繁体）、英文和中英混合。其他语言效果可能不佳。
</details>

<details>
<summary><b>Q: 如何获得最佳音质？</b></summary>

建议：
- 使用清晰、无噪音的参考音频
- 参考音频长度 3-10 秒
- 单人说话，避免背景音乐
- 情感强度 (emo_alpha) 设置在 0.6-0.8 范围
</details>

<details>
<summary><b>Q: 遇到错误怎么办？</b></summary>

1. 重启 Runtime：`运行时 → 重启运行时`
2. 检查是否选择了 GPU 运行环境
3. 确认 Google Drive 有足够空间（至少 5GB）
4. 查看 [使用说明.md](使用说明.md) 的故障排除部分
5. 在 Issues 中提问
</details>

---

## 🔧 开发与贡献

### 本地测试

```bash
# 克隆仓库
git clone https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
cd YOUR_REPO_NAME

# 在 Colab 中测试
# 上传 IndexTTS2_Colab_Setup.ipynb 到 Colab 并运行
```

### 贡献指南

欢迎提交 Pull Request！请确保：

1. 代码符合项目风格
2. 添加必要的注释
3. 更新相关文档
4. 测试通过后再提交

---

## 📜 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

**注意**：本项目是基于 [IndexTTS2](https://github.com/index-tts/index-tts) 的部署工具，IndexTTS2 模型本身遵循其原始许可证。

---

## 🙏 致谢

- [IndexTTS2](https://github.com/index-tts/index-tts) - Bilibili 开源的语音合成模型
- [Google Colab](https://colab.research.google.com/) - 提供免费 GPU 资源

---

## 📞 联系方式

- **问题反馈**：[GitHub Issues](https://github.com/YOUR_USERNAME/YOUR_REPO_NAME/issues)
- **IndexTTS2 官方社区**：
  - QQ群：663272642(4群) / 1013410623(5群)
  - Discord：https://discord.gg/uT32E7KDmy
  - 邮箱：indexspeech@bilibili.com

---

<div align="center">

**如果这个项目对你有帮助，请给个 ⭐ Star！**

Made with ❤️ for the IndexTTS2 Community

</div>
