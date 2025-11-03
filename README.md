# UV Python Base Image / UV Python 基础镜像

A base Docker image based on Debian Trixie Slim with UV package manager and configurable Python version support. Designed to be used as a foundation for Python applications.

基于 Debian Trixie Slim 的基础 Docker 镜像，集成了 UV 包管理器并支持可配置的 Python 版本。设计用作 Python 应用的基础镜像。

## Features / 特性

- Base: `debian:trixie-slim`
- UV package manager (version 0.9.7) / UV 包管理器 (版本 0.9.7)
- Configurable Python version installation / 可配置的 Python 版本安装
- Python version pinning / Python 版本固定
- Minimal image size / 最小化镜像大小

## Usage / 使用方法

### As Base Image / 作为基础镜像使用

```dockerfile
# In your application's Dockerfile
FROM yourname/uv-python:3.12

WORKDIR /app
COPY pyproject.toml uv.lock ./

# Install dependencies
RUN uv sync

COPY . .

# Run your application
CMD ["uv", "run", "python", "main.py"]
```

### Pull from Docker Hub / 从 Docker Hub 拉取

```bash
# Pull with default Python version (3.12)
docker pull yourname/uv-python:latest

# Pull with specific Python version
docker pull yourname/uv-python:3.11
docker pull yourname/uv-python:3.10
docker pull yourname/uv-python:3.13
```

### Build / 构建

```bash
# Build with default Python version (3.12)
docker build -t uv-python .

# Build with custom Python version
docker build --build-arg PYTHON_VERSION=3.11 -t uv-python-311 .
```

## Build Arguments / 构建参数

| Parameter / 参数 | Description / 描述 | Default / 默认值 |
|------------------|-------------------|-----------------|
| `PYTHON_VERSION` | Python version to install and pin | `3.12` |

## Tags / 标签

- `yourname/uv-python:latest` - Default Python version (3.12) / 默认 Python 版本 (3.12)
- `yourname/uv-python:3.12` - Python 3.12
- `yourname/uv-python:3.11` - Python 3.11
- `yourname/uv-python:3.10` - Python 3.10
- `yourname/uv-python:3.13` - Python 3.13

## License / 许可证

This project is licensed under the MIT License.

本项目采用 MIT 许可证。