#!/usr/bin/env python3
"""
IndexTTS2 Google Colab 快速部署脚本（命令行版本）
适用于需要在脚本中自动化调用的场景
"""

import os
import sys
import subprocess
import shutil
from pathlib import Path

# 配置
WORK_DIR = "/content/drive/MyDrive/IndexTTS2"
CODE_DIR = "/content/index-tts"
HF_MIRROR = "https://hf-mirror.com"

def run_command(cmd, description, check=True):
    """运行命令并显示进度"""
    print(f"\n{'='*60}")
    print(f"📌 {description}")
    print(f"{'='*60}")
    result = subprocess.run(cmd, shell=True, check=check)
    if result.returncode == 0:
        print(f"✅ {description} - 完成")
    else:
        print(f"❌ {description} - 失败")
        if check:
            sys.exit(1)
    return result.returncode == 0

def check_gpu():
    """检查GPU是否可用"""
    print("\n🔍 检查 GPU 状态...")
    run_command("nvidia-smi", "GPU 检查", check=False)

def mount_drive():
    """挂载 Google Drive（仅在 Colab 环境）"""
    try:
        from google.colab import drive
        print("\n📁 挂载 Google Drive...")
        drive.mount('/content/drive')
        os.makedirs(WORK_DIR, exist_ok=True)
        print(f"✅ Google Drive 已挂载到: {WORK_DIR}")
        return True
    except ImportError:
        print("⚠️ 非 Colab 环境，跳过 Drive 挂载")
        return False

def install_dependencies():
    """安装系统依赖"""
    commands = [
        ("apt-get update -qq && apt-get install -y git-lfs ffmpeg", "安装系统工具"),
        ("git lfs install", "配置 Git LFS"),
    ]
    
    for cmd, desc in commands:
        run_command(cmd, desc)

def clone_repository():
    """克隆代码仓库"""
    if os.path.exists(CODE_DIR):
        print(f"\n✅ 代码目录已存在: {CODE_DIR}")
        return
    
    os.chdir("/content")
    run_command(
        "git clone https://github.com/index-tts/index-tts.git",
        "克隆代码仓库"
    )
    os.chdir(CODE_DIR)
    run_command("git lfs pull", "下载大文件")

def install_python_deps():
    """安装 Python 依赖"""
    os.chdir(CODE_DIR)
    
    # 设置环境变量
    os.environ['HF_ENDPOINT'] = HF_MIRROR
    
    # 安装 uv
    run_command("pip install -q uv", "安装 uv 包管理器")
    
    # 安装项目依赖
    run_command(
        "uv sync --extra webui",
        "安装项目依赖（这可能需要几分钟）"
    )

def download_model():
    """下载或链接模型"""
    drive_checkpoint = Path(WORK_DIR) / "checkpoints"
    local_checkpoint = Path(CODE_DIR) / "checkpoints"
    
    # 检查 Drive 中是否已有模型
    if drive_checkpoint.exists() and (drive_checkpoint / "config.yaml").exists():
        print(f"\n✅ 在 Google Drive 中找到模型: {drive_checkpoint}")
        
        # 创建符号链接
        if local_checkpoint.exists():
            if local_checkpoint.is_symlink():
                local_checkpoint.unlink()
            else:
                shutil.rmtree(local_checkpoint)
        
        os.symlink(drive_checkpoint, local_checkpoint)
        print("✅ 模型链接完成")
        return
    
    # 需要下载模型
    print("\n📥 首次运行，开始下载模型...")
    print("⚠️ 模型约 5GB，需要 20-30 分钟，请耐心等待\n")
    
    # 安装下载工具
    run_command(
        'uv tool install "huggingface-hub[cli,hf_xet]"',
        "安装 HuggingFace CLI"
    )
    
    # 下载模型
    run_command(
        "~/.local/bin/hf download IndexTeam/IndexTTS-2 --local-dir=checkpoints",
        "下载模型文件"
    )
    
    # 复制到 Drive（如果已挂载）
    if drive_checkpoint.parent.exists():
        print("\n📤 保存模型到 Google Drive...")
        drive_checkpoint.parent.mkdir(parents=True, exist_ok=True)
        shutil.copytree(local_checkpoint, drive_checkpoint, dirs_exist_ok=True)
        print("✅ 模型已保存到 Google Drive")

def test_inference():
    """测试推理"""
    print("\n🎤 运行测试推理...")
    
    test_script = f"""
import sys
sys.path.insert(0, '{CODE_DIR}')
from indextts.infer_v2 import IndexTTS2

print("初始化模型...")
tts = IndexTTS2(
    cfg_path="checkpoints/config.yaml",
    model_dir="checkpoints",
    use_fp16=True,
    use_cuda_kernel=False,
    use_deepspeed=False
)

text = "这是一个测试音频，IndexTTS2 部署成功！"
output_path = "{WORK_DIR}/test_output.wav"

print(f"生成音频: {{text}}")
tts.infer(
    spk_audio_prompt='examples/voice_01.wav',
    text=text,
    output_path=output_path,
    verbose=True
)

print(f"✅ 测试音频已生成: {{output_path}}")
"""
    
    # 写入临时脚本
    test_file = "/tmp/test_inference.py"
    with open(test_file, 'w', encoding='utf-8') as f:
        f.write(test_script)
    
    # 运行测试
    os.chdir(CODE_DIR)
    run_command(f"uv run python {test_file}", "执行测试推理")

def main():
    """主函数"""
    print("""
╔════════════════════════════════════════════════════════════╗
║                                                            ║
║       IndexTTS2 Google Colab 一键部署脚本 v1.0            ║
║                                                            ║
║  功能：自动配置环境、下载模型、运行测试                    ║
║  作者：基于 IndexTTS2 官方文档                            ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝
    """)
    
    try:
        # 1. 检查 GPU
        check_gpu()
        
        # 2. 挂载 Drive（Colab 专用）
        mount_drive()
        
        # 3. 安装系统依赖
        install_dependencies()
        
        # 4. 克隆代码
        clone_repository()
        
        # 5. 安装 Python 依赖
        install_python_deps()
        
        # 6. 下载/链接模型
        download_model()
        
        # 7. 测试推理
        test_inference()
        
        print("""
╔════════════════════════════════════════════════════════════╗
║                                                            ║
║                    🎉 部署完成！                          ║
║                                                            ║
║  现在你可以：                                              ║
║  1. 使用 Jupyter Notebook 进行交互式生成                  ║
║  2. 直接调用 Python API 生成音频                          ║
║  3. 所有生成的文件会保存到 Google Drive                   ║
║                                                            ║
║  下次运行将直接使用 Drive 中的模型，无需重新下载！        ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝
        """)
        
        # 打印使用示例
        print("\n📝 快速使用示例：\n")
        print("=" * 60)
        print("""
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
    text="你要合成的文本",
    output_path=f"{WORK_DIR}/output.wav"
)
        """)
        print("=" * 60)
        
    except KeyboardInterrupt:
        print("\n\n⚠️ 用户中断")
        sys.exit(1)
    except Exception as e:
        print(f"\n\n❌ 发生错误: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)

if __name__ == "__main__":
    main()
