# TikTok Lite GO 45.0.56 — 存储防膨胀补丁 (v2)

针对 `com.tiktok.lite.go`（TikTok Lite GO 45.0.56，MT 签名杀手修改版）的二次修改：
**解决使用久了存储空间持续膨胀的问题**（缓存只增不减）。


> **v6 更新（2026-12-06）**：所有 IP/节点均可使用，无需 VPN。
> 根因：TikTok Lite 在客户端内置了**沙盒硬阻断链**（sandbox hard block）——
> 服务端下发 \`sandbox_hard_block_config\`（targetRuleGroupList 命中当前地区或通配 \`*\`）→
> \`X/4Hm.LC()\` 评估置位 → \`X/4Hm.L()\` → \`TTKNativeNetworkManager.setNativeHardBlockConfig\`
> → **native 网络层(ttnet)直接拦截请求** → 弹"此地区不可用"。
> v6 中和整条链（4 个方法全部恒空/恒 false），客户端不再自我阻断任何地区，
> 配合已有的地区伪装（ID 身份），任何 IP 都能进入并刷视频。

> **v14 更新（2026-12-06）**：v13 仍弹窗+断网 → 与 v5 等价却失败，说明"v5 正常"
> 很可能依赖当时的网络环境（印尼节点/服务端策略），"任意节点"其实从未真正实现。
> v14 = 重新攻"任意 IP"，采用 **v6→v7 全部失败后唯一从未测试过的组合**：
> - v6 失败 = TTK.setNativeHardBlockConfig 整体 no-op（破坏初始化路径）
> - v6b/v7 失败 = 传空 ArrayList（native 视为"允许清单为空→全拦"→断网）
> - **v14 = 只把评估器 4Hm.LC() 变纯 no-op**：服务端阻断配置到达也不武装 native，
>   TTK 保持原版、从不被调用（native 维持默认未武装态）；L() 若被调用则传
>   null 列表（与原版无配置态一致）；LB 恒 false。
> 同时保留 changeregion 7 处中和（v12/v13 已证不闪退）、v5 全部功能、175MB 锁定。
> 若 v14 仍失败 → 服务端按 IP 拒绝实锤（客户端无解），需印尼节点。
>
> **v13 更新（2026-12-06）**：**网络路径回退到 v5（最后确认正常的版本）的精确状态**。
> v12 证实：闪退根因 = v8 选区组件（移除后已能打开 ✓）。但弹窗+断网回归 ——
> 对照时间线（v4/v5 无弹窗有网 → v6 起弹窗+断网，而 v6 对网络路径的全部改动 =
> 硬阻断链 Java 补丁）→ **根因锁定为 v6/v6b 的硬阻断补丁本身**：原版 4Hm 链会把
> 服务端下发的**真实允许清单**（allowedCodeList/allowedDFIDList）传给 native，
> Java 侧强制传 (false,false,false,null,null) 反而让 native 进入"无允许清单"状态。
> v13 撤销 v6/v6b/v7 对网络路径的全部补丁：4Hm 恢复原版（逐指令审计 0 差异）、
> changeregion 7 处补丁全部撤销（恢复原始方法体）。现在 classes2 = 原版+地区伪装
> 1 处、classes3 = 原版+v5 七补丁，与 v5 唯一的功能差 = classes16 的 Lock。
> **代价**：v6 追求的"任意节点可用"暂缓（需要 native 层方案）。优先恢复稳定。
> 175MB 储存锁定（清空+反复清空模式）保留。
>
> **v12 更新（2026-12-06）**：**分阶段回退，稳定性优先**。
> v11 修复 6 处验证错误后仍闪退，证明闪退源不止一处或藏得更深（无法在沙盒内直接
> 运行 Android 定位）。v12 策略：**回退到最后确认可用的 v7 配置**，只保留一个新功能：
> ① **移除开屏选区全部组件**（Boot/ChooseStarter/ChooserActivity/Ca/Cb 从 dex 与
> manifest 中完全移除；Region 恢复 v7 静态版"印尼"）。选区功能推迟到 v13 重新设计。
> ② **175MB 储存锁定保留**，但改为**清空+反复清空模式**（不再对缓存目录做写保护；
> 巡检每 10 分钟/6 小时把缓存清回 0）。v8 版 Lock 中 chmodRW 循环内误调 chmodRO
> 的复制粘贴错误一并消除。App 数据库与 files 目录不受影响。
> 现在的 dex/manifest 与 v7（正常运行版本）逐指令一致，仅多一个 Lock 类与
> runClean 中的一行调用（均在 try/catch 内、后台线程执行）。
>
> **v11 更新（2026-12-06）**：**找到真正的闪退根因并修复**（v8/v9/v10 三版共同携带）。
> v10 恢复 origin.apk 后仍闪退，证明闪退与 origin.apk 无关（v9 的判断有误，特此更正）。
> 逐指令审计发现：v8 新增的选区组件 smali 有 6 处验证错误 ——
> ① \`ChooseStarter\` 未声明 \`.implements Application$ActivityLifecycleCallbacks\`
> （传给 registerActivityLifecycleCallbacks 的参数类型不匹配 → Boot 类验证失败 →
> VerifyError → ShellApplication.onCreate 启动数毫秒内崩溃，且调用点无保护）；
> ② 同类未声明 \`.implements Runnable\`（postDelayed 参数）；③④ \`Ca/Cb\` 未声明
> \`.implements DialogInterface$OnClickListener\`；⑤ onActivityResumed 的
> const-wide 寄存器溢出到 p0/p1 参数槽（.registers 6 → 8）；⑥ onCreate 第二个
> new-array 用数组对象当 size 操作数（必须 int）。全部已修复。
> **双保险**：Boot 调用点已包 try/catch Throwable（未来任何启动注入问题只会降级、不再闪退）。
> 体量维持 46.6MB（origin.apk 保留 —— v1–v7 实证配置；v9 瘦身实验的教训：稳定性优先）。

> **v10 更新（2026-12-06）**：修复 v9 闪退 + 储存锁定阈值 225MB → **175MB**。
> **闪退根因**：v9 移除的 `assets/SignatureKiller/origin.apk` 并非无用负载 ——
> 签名杀手的 native 钩子（killOpen）会把"App 读取自身 APK 文件"的调用重定向到这份
> 原版副本，字节系 native 层会对自身 APK 做**文件级完整性校验**（哈希比对，无需
> 签名块字符串，故静态扫描未能发现）。钩子无目标时校验读到修改过的 APK → native
> 直接中止 → 启动闪退。v10 **恢复该资产**（体积回到 46.6MB），并撤销启动时的残留
> 清理逻辑（该清理会误删钩子目标）。**结论：签名杀手机制完整保留，体积优化以
> 功能正确性优先。**
> **储存锁定阈值**：受管缓存总量达 **175MB** 时清空并写保护缓存目录树
> （内部缓存 + 代码缓存 + 外部缓存；数据库与 files 目录不受影响）。

> **v8 功能块（v12 起选区暂被移除，待 v13 重新设计）**：
> ① **开屏地区选择（已移除）**：每次冷启动时，选区页面会覆盖在开屏画面上（返回键已屏蔽），
> 选择地区并点「进入 TikTok」后才继续。支持 印尼(默认)/越南/泰国/马来西亚/菲律宾/
> 巴西/墨西哥/土耳其/日本/美国 共 10 个地区，选择**持久化保存**（下次启动自动预选）。
> 地区同时驱动国家码与运营商 MCCMNC 伪装漏斗（`bin.mt.janitor.Region` 动态化）。
> ② **强制禁用储存（v10 起 175MB）**：受管缓存目录（cache + codeCache + 外部缓存）总量
> 达到 **175MB** 时，立即清空并**写保护整个缓存目录树**（目录去写权限，App 自身
> 无法再创建缓存文件）——储存增长被硬性禁用。此后每次清理巡检（前台 10 分钟 /
> 6 小时闹钟）都会重新确认锁定并保持缓存为空。应用数据库与 files 目录不受影响。
>
> **v7 更新（2026-12-06）**：修复 v6b 实测仍弹窗 + 断网的两个根因。
> ① **断网根因（v6b 教训的最终修正）**：v6b 给 `setNativeHardBlockConfig`
> 传的是**空 ArrayList**，但原版在"无配置"时传的是 **null**——native 层把
> "非 null 的空允许列表"理解为"允许清单为空 → 全部拦截"，导致所有请求失败
> （"网络无法连接"）。v7 恢复原版实现并在无配置态传 `(false,false,false,null,null)`，
> 与原版未下发配置时的行为**逐参数一致**，orbu 初始化路径完整保留。
> ② **弹窗根因（新定位）**：弹窗并非来自硬阻断链，而是来自 **changeregion SDK**
> 的门禁链：启动任务请求 `settings/region_info` → 服务端返回
> `{enable, localizedCountry, redirectUrl, statusEvent}` →
> `X/6EB.shouldShowEntrance` → `PNSChangeRegionServiceImpl.LC()` 放行 →
> 弹出"此地区不可用/下载 TikTok"。v7 中和该链 7 个方法：
> `PNSChangeRegionServiceImpl.LC/LII/LCI/LFF` 恒 false / no-op，
> `X/6EB.LC(shouldShowEntrance)` 恒 false、`L/LBL`（region_info 拉取与写入）no-op。
> **未改动** `StoreRegionInterceptor`（请求参数完整性）与登录/注册功能。
>
> **v6b 修复（2026-12-06）**：v6 曾把 \`setNativeHardBlockConfig\` 整个 no-op，
> 但该调用走 orbu/pumbaa 安全 SDK 的初始化路径，跳过会影响请求签名 → 全部请求失败
> （"网络无法连接"）。v6b 改为**恢复原始实现 + 显式传 false/false/false/空列表/空列表**
> （解除武装但不跳过初始化），4Hm.LC() 只触发解除、LB() 恒 false。

> **v5 更新（2026-12-06）**：跳过强制登录，游客直接刷 TikTok。
> 补丁点（全部恒返回 false，只关"强制"不关登录功能本身）：
> - \`MandatoryLoginService.L/LB\`（classes4）：入口 key 强制登录判定、新安装强制登录判定
> - \`NewUserJourneyService.L/LBL/LCC\`（classes3）：新用户强制旅程（NUJ）三个入口
> 正常的登录/注册功能不受影响（想登录随时可登录）。

> **v4 更新（2026-12-06）**：修复"此地区 TikTok Lite 不可用"。
> 根因：地区可用性由服务端按 IP + 设备地区参数判定（日本不在 TikTok Lite 开放市场）。
> v4 新增 **地区伪装组件**（`bin.mt.janitor.Region`，默认印尼 ID）：
> - 7 个地区漏斗（电话 SIM/运营商/网络国家、Locale 国家、AppLog 采集器）统一返回伪装地区
> - 设备注册采集器（X/3mn）与主地区解析器（X/6CX.L()）恒返回伪装地区
> - 客户端地区身份完全一致（sim_region/sys_region/carrier_region/store_region 全为 ID）
> - **服务端仍按 IP 判定**：注册/登录时需配合印尼等 Lite 开放地区的 VPN/网络环境

> **v3 更新（2026-12-06）**：修复“无法登录/访问频繁/注册提示版本过低”。
> 根因：底包 45.0.56 已被 TikTok 服务端列入过旧版本（最新版为 48.1.51，2026-12-04 发布）。
> v3 将版本号整体伪装为最新版 **48.1.51 (481051)**：manifest versionCode/versionName +
> 全部 3 处 dex 版本字符串（classes.dex 1 处、classes3.dex 2 处），保持上报一致。
> 其余与 v2 完全相同；原版 13,783 + 10,892 个类经逐指令比对 0 差异（版本字符串除外）。

> **v2 重要修复**：v1 曾把 Application 入口改为继承 `ShellApplication` 的新类，
> 但 `ShellApplication` 是 **`final` 类**（另有一处 Log.i 寄存器数错误），导致 ART
> 验证失败、启动即闪退。v2 改为不改入口类、在 `ShellApplication.onCreate` 内注入
> 受保护调用，并对 `classes3.dex` 全量（10,892 个类、23 万条指令）逐指令比对验证。

## 修改内容（v2 架构）

| 文件 | 改动 |
|---|---|
| `AndroidManifest.xml` | **application 类名不变**；仅新增 `bin.mt.janitor.JanitorReceiver`（exported=false） |
| `classes3.dex` | 仅 `ShellApplication.onCreate()` 尾部注入 `try/catch(Throwable)` 全包裹的 `Janitor.kick()` 调用，其余 10,891 个类逐指令 0 差异 |
| `classes15.dex` | **原字节不动**（MT 签名杀手 + HiddenApiBypass 完整保留） |
| `classes16.dex` | 新增：`Janitor`（清理核心）、`Worker`（后台线程）、`JanitorReceiver`（广播入口）、`Region`（地区伪装配置：REGION=ID, MCCMNC=51010，改这一个文件即可切换目标地区） |
| `classes.dex` | v4：地区漏斗 `X/0qy`(SIM/运营商/网络国家)、`X/0r0`(Locale)、`X/2Fp`(AppLog) → Region 常量 |
| `classes2.dex` | v4：设备注册采集器 `X/3mn` 的 SIM/Locale 回退 → Region 常量 |
| `classes3.dex` | v4：主地区解析器 `X/6CX.L()` → Region 常量（所有地区门禁恒通过）<br>v5：`NewUserJourneyService.L/LBL/LCC` → 恒 false（跳过新用户强制登录旅程） |
| `classes4.dex` | v5：`MandatoryLoginService.L/LB` → 恒 false（跳过强制登录墙） |
| `classes2.dex`(v6) | 沙盒硬阻断链中和：`X/4Hm.LC/L/LB` + `TTKNativeNetworkManager.setNativeHardBlockConfig` → 恒空/恒 false（所有地区不再被客户端自我阻断） |

### 触发时机
- **App 启动**（onCreate 注入，任何异常被 try/catch 吞掉，绝不影响 App）
- 前台期间每 10 分钟自动复查（Handler 自续）
- 每 6 小时闹钟（`setAndAllowWhileIdle`，App 未开也生效，触发后自动续排）
- 开机 `BOOT_COMPLETED`、应用更新 `MY_PACKAGE_REPLACED`

### 清理策略（保守，只动可再生缓存）
- 标准缓存：`cache/`、`code_cache/`、外部 `cache/`；files 下名字含
  `cache/temp/tmp` 的目录（两级深）按缓存清；`log/logs/tlog/log2` 按日志清
- 缓存目录：删 7 天以上旧文件 → 仍 > 400 MB 时删 30 分钟以上 → 仍超则清空
- 日志目录：删 3 天以上，仍 > 50 MB 则清空
- 其余目录（下载、草稿等用户数据）一律不碰；清理全程 try/catch

## 构建（复现）

环境：Python3 + JDK（`pip install jdk4py`）+ smali/baksmali jar + apksigner jar

```bash
# 1. classes3.dex：baksmali → 注入 onCreate → smali
java -jar baksmali.jar d -o out3 classes3.dex
#    （编辑 out3/.../ShellApplication.smali 的 onCreate，见仓库 mod/smali 说明）
java -jar smali.jar -a 21 -o classes3_new.dex out3

# 2. classes16.dex：由 mod/smali/bin/mt/janitor 组装
java -jar smali.jar -a 21 -o classes16.dex mod/smali/bin/mt/janitor

# 3. 打清单补丁（只加 receiver，不改 application 类名）
python3 mod/tools/axml_edit.py AndroidManifest.xml AndroidManifest_patched.xml

# 4. 组包（zipalign 式对齐；classes15 用原字节）
python3 mod/tools/build_apk.py --src <三个zip所在目录> --work . --out aligned.apk

# 5. 签名（mod-signkey.p12，密码 litemod123，v1+v2+v3）
java -jar apksigner.jar sign --ks mod/tools/mod-signkey.p12 \
  --ks-key-alias litemod --ks-pass pass:litemod123 --key-pass pass:litemod123 \
  --min-sdk-version 21 --out final.apk aligned.apk
```

## 安装说明

- 与本系列之前的版本签名一致，可直接覆盖安装
- 版本号伪装为 48.1.51：仅用于绕过服务端“版本过低”拦截；如后续 TikTok 要求更高版本，需提供更新的底包重新制作
- 与**原修改版**（原作者密钥）签名不同，需先卸载原版再安装
- Android 5.0+，仅 arm64-v8a（与原包一致）
