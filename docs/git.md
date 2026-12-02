# git

## 初始化

```bash
git init
```

在当前目录初始化git仓库。

## 设置本地用户

```bash
git config --local user.name Jinvic
git config --local user.email jinvic@jinvic.top
```

单独设置本仓库用户，方便的区分工作和个人项目。

## 查看分支

```bash
git branch
git branch -v
git branch -vv
```

- 无选项：仅显示分支列表。当前分支前有`*`标记。
- `-v`：额外显示分支上最新提交的短sha，提交信息和相比上游的提前/落后情况。
- `-vv`：额外显示上游分支。

```txt
> git branch
  master
  migrate/master
  migrate/test
* test

> git branch -v
  master         799e60ac Merge branch 'test'
  migrate/master fdd7680a [behind 1] feat: xxx
  migrate/test   9a678136 [ahead 4] fix: xxx
* test           be752b5e refactor: xxx

> git branch -vv
  master         799e60ac [origin/master] Merge branch 'test'
  migrate/master fdd7680a [dsl/master: behind 1] feat: xxx
  migrate/test   9a678136 [dsl/test: ahead 4] fix: xxx
* test           be752b5e [origin/test] refactor: xxx
```

## 查看提交

```bash
git log [<options>] [<revision-range>] [[--] <path>…​]
```

```bash
git log -1
git log --oneline -5
git log --stat -1
```

- 无选项：显示所有信息，包括完整sha，同步上游分支，标签，作者，提交时间，完整提交信息等。
- `--oneline`：显示短sha和提交信息。其他元数据一致。
- `--oneline`：额外显示文件变更的统计信息。

```txt
> git log -1
commit 07a4f7587abf36e573385f38ebaaf310d4356b36 (HEAD -> main, tag: v1.1.1, origin/main, origin/HEAD)
Author: Jinvic <jinvic@jinvic.top>
Date:   Fri Nov 20 16:19:28 2026 +0800

    Add configurable server.max_body and cut v1.1.1.

    Co-authored-by: Cursor <cursoragent@cursor.com>

> git log --oneline -5
07a4f75 (HEAD -> main, tag: v1.1.1, origin/main, origin/HEAD) Add configurable server.max_body and cut v1.1.1.
22be13e (tag: v1.1.0) Add mox source driver and cut v1.1.0.
a0eb6e0 (tag: v1.0.2) Inject Docker image version via ldflags and cut v1.0.2.
928f0be (tag: v1.0.1) Fix AstrBot auth to use X-API-Key and cut v1.0.1.
5226ccb (tag: v1.0.0) Cut v1.0.0: CEL when filters and first stable release.

> git log --oneline --stat -1
07a4f75 (HEAD -> main, tag: v1.1.1, origin/main, origin/HEAD) Add configurable server.max_body and cut v1.1.1.
 CHANGELOG.md                | 12 +++++++++
 README.en.md                |  2 +-
 README.md                   |  2 +-
 config.example.yaml         |  3 ++-
 internal/app/app.go         |  7 ++++++
 internal/app/config.go      |  8 ++++++
 internal/app/config_test.go | 59 +++++++++++++++++++++++++++++++++++++++++++++
 internal/app/handler.go     | 22 +++++++++++------
 internal/app/size.go        | 50 ++++++++++++++++++++++++++++++++++++++
 internal/app/size_test.go   | 44 +++++++++++++++++++++++++++++++++
 10 files changed, 199 insertions(+), 10 deletions(-)
```
