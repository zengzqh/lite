# TikTok Lite GO 45.0.56 — 存储防膨胀补丁

针对 `com.tiktok.lite.go`（TikTok Lite GO 45.0.56，MT 签名杀手修改版）的二次修改：
**解决使用久了存储空间持续膨胀的问题**（缓存只增不减）。

## 修改内容

新增一个"存储管家"组件（4 个 smali 类，合并进 `classes15.dex`）：

| 类 | 作用 |
|---|---|
| `bin.mt.janitor.JanitorApplication` | 替换清单中的 Application 入口（继承原 `ShellApplication`，行为不变），启动时触发清理 |
| `bin.mt.janitor.Janitor` | 清理核心：缓存扫描、按"过期时间 + 容量上限"分级删除 |
| `bin.mt.janitor.Worker` | 后台线程，执行清理并在应用前台期间每 10 分钟自动复查 |
| `bin.mt.janitor.JanitorReceiver` | 清单注册的广播接收器：开机 (`BOOT_COMPLETED`)、应用更新后 (`MY_PACKAGE_REPLACED`)、以及自续的 6 小时闹钟 (`bin.mt.janitor.ALARM`) 触发清理 |

### 清理策略（保守，只动可再生的缓存）

- **标准缓存目录**：`cache/`、`code_cache/`、外部 `cache/` 全部纳入管理
- **files 目录**：自动识别名字含 `cache`、`temp`、`tmp` 的子目录（两级深度）按缓存清理；
  名为 `log`/`logs`/`tlog`/`log2` 的按日志清理；**其余目录一律不动**（下载数据、草稿等不受影响）
- **删除规则（每轮、每个缓存目录）**：
  1. 删除 7 天以上的旧文件
  2. 若剩余仍 > 400 MB → 删除 30 分钟以上的文件
  3. 若仍 > 400 MB → 全部清空（缓存可再生，安全）
- **日志目录**：删除 3 天以上的文件；仍 > 50 MB 则清空
- 所有清理全程 try/catch，**任何异常都不影响 App 正常运行**；只删除文件、不删目录结构

效果：缓存总量被限制在约 400 MB 以内并随时间自动回落，长期使用不再无限膨胀。

## 与原修改版的关系

- 原修改链 `ShellApplication extends KillerApplication`（MT 签名杀手）完整保留：
  `classes15.dex` 中原有 11 个类经 baksmali/smali 往返后**字节码逐指令比对 0 差异**
- 清单只改两处：application 类名 → `JanitorApplication`；新增一个 `exported=false` 的 receiver
- `resources.arsc`、`res/`、`lib/`、`assets/` 等资源完全未动

## 构建（复现）

环境：Python3 + JDK（`pip install jdk4py` 即可提供 java）+ smali/baksmali jar + apksigner jar

```bash
# 1. 解出 3 个 zip，baksmali classes15.dex，并入 janitor smali 后重新 smali
java -jar baksmali.jar d -o out15 classes15.dex
cp mod/smali/bin/mt/janitor/*.smali out15/bin/mt/janitor/
java -jar smali.jar -a 21 -o classes15_new.dex out15

# 2. 打清单补丁（二进制 AXML 编辑，不动 resources.arsc）
python3 mod/tools/axml_edit.py AndroidManifest.xml AndroidManifest_patched.xml

# 3. 组包（自动做 zipalign 式对齐）
python3 mod/tools/build_apk.py --src <三个zip所在目录> --work . --out aligned.apk

# 4. 签名（仓库内附带的 mod-signkey.p12，密码 litemod123，与已发布版本签名一致）
java -jar apksigner.jar sign --ks mod/tools/mod-signkey.p12 \
  --ks-key-alias litemod --ks-pass pass:litemod123 --key-pass pass:litemod123 \
  --min-sdk-version 21 --out final.apk aligned.apk
```

签名策略：v1 + v2 + v3（`apksigner verify` 验证通过）；`resources.arsc` 未压缩且 4 字节对齐
（targetSdk 30+ 的安装要求）。

## 安装说明

- 签名与原修改版不同（原作者未提供密钥），**需先卸载旧版再安装**
- 系统为 Android 5.0（API 21）及以上，仅 arm64-v8a（与原包一致）
