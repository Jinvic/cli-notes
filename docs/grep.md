# grep

```bash
grep [options] pattern [files]
```

- `pattern` 表示要查找的字符串或正则表达式。
- `files` 表示要查找的文件名，可以同时查找多个文件，如果省略 files 参数，则默认从标准输入中读取数据。例如配合`ls`和`cat`等命令在标准输出中二次查找。

```bash
ls | grep -i "just"
cat docker-compose.yml | grep -ni "network"
```

## 常用选项

- `-i`：忽略大小写进行匹配。
- `-n`：显示匹配行的行号。
- `-r`：递归查找子目录中的文件。

- `-A<显示行数>`：显示匹配行前若干行。
- `-B<显示行数>`：显示匹配行后若干行。
- `-C<显示行数>`：显示匹配行前后若干行。

- `--include=GLOB`：只搜索匹配的文件。
- `--exclude=GLOB`：跳过匹配的文件。
- `--exclude-from=FILE`：从文件读取要排除的模式，常配合.gitignore使用，但只能用于排除文件。
- `--exclude-dir=GLOB`：跳过匹配的目录。
