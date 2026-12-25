### 2026-12-24 Version 1.2.0
* 修复 `readAsJSON` 将 JSON 数组响应转换为空字典的问题，保留数组元素及顺序。
* `readAsJSON` 在非法 JSON、尾逗号及无效 UTF-8 时抛出可诊断的 `TeaError`，不再静默返回空字典。

### 2026-11-24 Version 1.1.1
* 新增可选 `RuntimeOptions.ossPrivateUrl`，支持 OSS PrivateLink 上传地址及模型序列化往返。

### 2025-05-15 Version 1.0.7
* Codegen model.

### 2024-07-08 Version 1.0.6
* Support extends query parameters.

### 2024-05-13 Version 1.0.5
* Support extends parameters.

### 2024-04-09 Version 1.0.4
* Resolve InputStream data read as bytes.

### 2023-06-26 Version 1.0.3
* Support static method `assertAsInteger()`.

### 2022-11-16 Version 1.0.2
* Support ca params for server and client.