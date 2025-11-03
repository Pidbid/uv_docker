# UV Python Image Tests / UV Python 镜像测试

This directory contains comprehensive tests for the UV Python Docker images.

此目录包含 UV Python Docker 镜像的完整测试套件。

## Test Structure / 测试结构

```
test/
├── README.md                    # This file / 本文件
├── basic_test.py               # Basic functionality test / 基础功能测试
├── test_image.sh               # Main test automation script / 主测试自动化脚本
└── sample_project/             # Sample Python project / 示例 Python 项目
    ├── pyproject.toml          # Project configuration / 项目配置
    └── main.py                 # Sample application / 示例应用
```

## Quick Start / 快速开始

### Prerequisites / 前置要求
- Docker installed and running / 已安装并运行 Docker
- bash shell / bash 环境

### Run All Tests / 运行所有测试

```bash
# Default test (uses wicos/uv-python:3.12)
cd test
chmod +x test_image.sh
./test_image.sh

# Custom image name and version
./test_image.sh myuser/uv-python 3.11
```

## Test Coverage / 测试覆盖

### 1. Basic Functionality Tests / 基础功能测试
- Python version verification / Python 版本验证
- UV installation check / UV 安装检查
- UV Python version management / UV Python 版本管理
- Path validation / 路径验证

### 2. Project Workflow Tests / 项目工作流测试
- UV project initialization / UV 项目初始化
- Dependency management / 依赖管理
- UV sync functionality / UV 同步功能
- Application execution / 应用程序执行

### 3. Network Tests / 网络测试
- Package installation from PyPI / 从 PyPI 安装包
- HTTP requests functionality / HTTP 请求功能
- Mirror connectivity (for Chinese version) / 镜像连接性（中国版本）

## Manual Testing / 手动测试

### Test Standard Image / 测试标准镜像
```bash
# Build image
docker build -t test-uv-python ../Dockerfile

# Run basic tests
docker run --rm test-uv-python python3 /app/test/basic_test.py

# Test with sample project
docker run --rm -v $(pwd)/sample_project:/app test-uv-python uv run python main.py
```

### Test Chinese Image / 测试中国镜像
```bash
# Build image
docker build -t test-uv-python-cn ../Dockerfile.cn

# Run tests
docker run --rm test-uv-python-cn python3 /app/test/basic_test.py

# Test package installation
docker run --rm test-uv-python-cn sh -c "cd /tmp && uv init test && cd test && uv add requests && uv run python -c 'import requests; print(requests.__version__)'"
```

## Expected Results / 预期结果

All tests should pass and show output similar to:

所有测试都应该通过并显示类似输出：

```
[INFO] UV Python Image Test Suite
[INFO] ============================
[INFO] ✓ Build successful for Standard Version
[INFO] ✓ Basic functionality test passed
[INFO] ✓ UV project functionality test passed
[INFO] ✓ UV sync functionality test passed
[INFO] ✓ Standard version ready for use!
[INFO] ✓ Build successful for Chinese Version
[INFO] ✓ Basic functionality test passed
[INFO] ✓ UV project functionality test passed
[INFO] ✓ UV sync functionality test passed
[INFO] ✓ Chinese version ready for use!
[INFO] ✓ All tests completed successfully!
[INFO] Images are ready for production use:
[INFO]   - Standard: wicos/uv-python:3.12
[INFO]   - Chinese:  wicos/uv-python:3.12-cn
```

## Troubleshooting / 故障排除

### Common Issues / 常见问题

1. **Permission denied / 权限拒绝**
   ```bash
   chmod +x test_image.sh
   ```

2. **Image not found / 镜像未找到**
   - The script will automatically build images if they don't exist
   - 脚本会自动构建不存在的镜像

3. **Network issues / 网络问题**
   - For Chinese version, ensure internet connectivity
   - 对于中国版本，确保网络连接

4. **Test failures / 测试失败**
   - Check Docker logs for detailed error messages
   - 检查 Docker 日志获取详细错误信息

### Debug Mode / 调试模式

To run tests with additional debug output:

运行带有额外调试输出的测试：

```bash
# Enable debug mode
DEBUG=1 ./test_image.sh

# Or run individual tests manually
docker run --rm -it test-uv-python bash
```

## Contributing / 贡献

To add new tests:

添加新测试：

1. Create test script in `test/` directory / 在 `test/` 目录中创建测试脚本
2. Update `test_image.sh` to include new test / 更新 `test_image.sh` 包含新测试
3. Update this README / 更新此 README
4. Test with both standard and Chinese versions / 测试标准和中国版本