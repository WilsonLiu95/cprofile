# 命名规则（Naming V2）

## 核心

- 用户可见名：`slug`
- 内部唯一：`profile_id`
- 兼容旧名：`aliases`

## 自动命名

`<email_short>_<space_short>_<h4>`

其中：
- `email_short`：邮箱简写
- `space_short`：空间名简写
- `h4`：`sha256(tool|account_key|space_key)` 前 4 位

## 多空间支持

同一账号在不同空间会得到不同 `space_key`，因此 slug 天然可并存。

## 兼容策略

旧 `name` 会自动写入 `aliases`，旧命令可继续使用。
