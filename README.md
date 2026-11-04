# byobu-config

![Release](https://img.shields.io/github/release/ryonakagami/byobu-config.svg)
![License](https://img.shields.io/github/license/ryonakagami/byobu-config.svg)
![Issues](https://img.shields.io/github/issues/ryonakagami/byobu-config.svg)

---

## Scope

- `byobu`のセットアップ用レポジトリ
- `src/linux`と`src/macos`に、各OS向けの`~/.byobu`設定を格納
- Ubuntu / macOS（Homebrew版Byobu、tmuxバックエンド）に対応

## 機能

![display picture](./img/byobu_image.png)

**Left Status**

- OS 情報
- hostname
- Window 情報

**Right Status**

- reboot required の有無
- CPU使用率
- メモリ使用率
- Disk使用率
- GPU使用率 / VRAM使用率
- uptime

## Installation

セットアップ前に `.bak` などで既存の `~/.byobu` ディレクトリをバックアップしておくことを推奨します．

macOSでは、先にHomebrewでByobuをインストールします。

```sh
brew install byobu macmon jq
```

各ディレクトリの中身（隠しファイルを含む）を`~/.byobu`にコピーするだけで使用できます。
スクリプトには実行権限を付与済みです。Byobu本体は事前にインストールしてください。

```sh
mkdir -p ~/.byobu
# macOS
cp -R src/macos/. ~/.byobu/
# Linuxでは上のコピーの代わりに実行
# cp -R src/linux/. ~/.byobu/
byobu-tmux
```

または、OSを自動判定するインストーラを使用します。設定先の作成と実行権限の付与も行います。

```sh
bash install.sh
byobu-tmux
```

`BYOBU_CONFIG_DIR`を指定した場合は、そのディレクトリにインストールします。
既存のByobuセッションには、セッションを起動し直して反映してください。

### macOSでの表示

- CPU: `top`のidle以外の割合を表示します。
- RAM: 物理メモリからfree / inactive / speculativeページを差し引いた割合です。`vm_stat`のページサイズを使うため、Intel / Apple Siliconの両方に対応します。アクティビティモニタの「メモリプレッシャー」とは異なる指標です。
- Disk: `/System/Volumes/Data`がある場合はその使用率を表示します。`statusrc`の`MONITORED_DISK`で変更できます。
- GPU: Apple Siliconでは`macmon`と`jq`を使い、`GPU: 23%`の形式で表示します。macmonの画面と同じクロック補正済み使用率（`gpu_scaled_ratio`、旧版は`gpu_usage[1]`）を百分率に変換します。1回の取得に約1秒かかります。取得できない場合は表示しません。
- Apple Siliconはユニファイドメモリのため、このGPU表示にはVRAM使用量を含めません。
- reboot requiredはByobu標準の機能を使用し、OSが対応する場合に表示します。

## Dependency

|プログラム|説明|インストール|
|---|---|---|
|`gpustat` / `python3`|任意。NVIDIA GPU使用状況の表示用|`pipx install gpustat`（Python 3も必要）|
|`macmon` / `jq`|任意。macOS / Apple SiliconのGPU使用率表示用|`brew install macmon jq`|

## Customization

### Editorの選択

Ubuntuでは`select-editor`を実行することで，printscreenの表示先など，`byobu`がデフォルトで開くエディタを選択することができる：

```zsh
% select-editor

Select an editor.  To change later, run 'select-editor'.
  1. /bin/nano        <---- easiest
  2. /usr/bin/vim.basic
  3. /usr/bin/nvim
  4. /usr/bin/vim.tiny
  5. /usr/bin/code
  6. /bin/ed
```

macOSではシェルの設定（`~/.zshrc`など）でエディタを指定します。

```sh
export EDITOR=vim
export VISUAL="$EDITOR"
```
