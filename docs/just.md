# just

## 杂项

```bash
# 查看版本
just --version

# 查看可用命令列表
just --list
```

## 设置shell

```just
# 废弃
set windows-shell := ["pwsh", "-c"]

# 条件属性用于顶层条目的特性在1.56.0添加
[windows]
set shell := ["pwsh", "-c"]
```

指定Windows平台上使用的shell，对其他平台无影响。

一个更完善的pwsh跨平台脚本参见[powershell.just](https://github.com/casey/just/blob/master/examples/powershell.just):

```just
# Cross platform shebang:
shebang := if os() == 'windows' {
  'powershell.exe'
} else {
  '/usr/bin/env pwsh'
}

# Set shell for non-Windows OSs:
set shell := ["powershell", "-c"]

# Set shell for Windows OSs:
set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

# If you have PowerShell Core installed and want to use it,
# use `pwsh.exe` instead of `powershell.exe`

shell:
  Write-Host "Hello, world!"

shebang:
	#!{{shebang}}
	$PSV = $PSVersionTable.PSVersion | % {"$_" -split "\." }
	$psver = $PSV[0] + "." + $PSV[1]
	if ($PSV[2].Length -lt 4) {
		$psver += "." + $PSV[2] + " Core"
	} else {
		$psver += " Desktop"
	}
	echo "PowerShell $psver"
```

## 默认配方

默认使用第一个配方作为默认配方，也可以使用`[default]`属性设置默认配方。

可以使用`default-list`<sup>1.52.0</sup>将默认行为改为列出可用配方。

```just
set default-list := true
```

## 别名

```just
# 为配方设置别名
alias b := build

# 配方
build:
    zensical build
```

## 变量

```just
tmpdir  := `mktemp -d`
version := "0.2.7"
tardir  := tmpdir / "awesomesauce-" + version
tarball := tardir + ".tar.gz"

publish:
  rm -f {{tarball}}
  mkdir {{tardir}}
  cp README.md *.c {{tardir}}
  tar zcvf {{tarball}} {{tardir}}
  scp {{tarball}} me@server.com:release/
  rm -rf {{tarball}} {{tardir}}
```

使用`:=`语法创建变量，在配方中使用双花括号`{{...}}`引用变量。

可以使用`--evaluate`查看配方中的变量。

```bash
# 打印所有变量
just --evaluate
# bar := "world"
# foo := "hello"

# 打印单个变量
just --evaluate foo
# hello
```

## 配方参数

```just
build target:
  @echo 'Building {{target}}…'
  cd {{target}} && make
```

配方参数直接放在配方名后面，在配方内部和变量一样通过双花括号`{{...}}`引用。

```just
default := 'all'

test target tests=default:
  @echo 'Testing {{target}}:{{tests}}…'
  ./test --tests {{tests}} {{target}}
```

配方参数可以使用`=`赋默认值。

## 环境变量

环境变量在所有just配方中可用。

可以使用`export`将just变量导出为环境变量。

```just
export TESTVAR := "test"

echo:
    echo $env:TESTVAR
```

可以使用`$`前缀将配方参数作为环境变量导出。

```just
echo $TESTVAR:
    echo $env:TESTVAR
```

可以使用`[env(NAME, VALUE)]`属性把环境变量导出到特定的配方中.

```just
[env("TESTVAR", "test")]
echo:
    echo $env:TESTVAR
```

当`export`顶层条目被设置时，所有的just变量都会被导出为环境变量。

```just
set export := true

TESTVAR := "test"

echo:
    echo $env:TESTVAR
```

## 工作目录

配方的每一行都由一个新的shell执行，所以如果在某一行改变了工作目录，它不会对后面的行产生影响。

要解决这个问题，要么在同一行调用`cd`。可以结合`\`换行使用，让just脚本仍保持多行结构的可读性。

```just
foo:
  cd bar && pwd

foo:
  cd bar && \
  pwd
```

要么使用shebang配方。shebang配方的正文会被提取出来作为脚本运行，因此整个配方由同一个shell实例执行。于是某一行的cd会影响后面的行，就像在shell脚本中一样。

```just
foo:
  #!/usr/bin/env bash
  cd bar
  pwd
```

just默认在执行配方时使用justfile所在目录。可以使用`[no-cd]`属性<sup>1.9.0</sup>禁用这一行为，让配方在运行命令的目录执行。

```just
@pwd:
    pwd

[no-cd]
@pwd-no-cd:
    pwd
```

```console
$ just --dump
@pwd:
    pwd

[no-cd]
@pwd-no-cd:
    pwd
$ just pwd
/
$ cd tmp
$ just pwd
/
$ just pwd-no-cd
/tmp
```
