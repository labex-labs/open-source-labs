# 使用动态导入

本步骤将仅在需要时加载格式化器模块。从 `structly/tableformat/formatter.py` 中删除 `TableFormatter` 下面的三个导入。保留注册表和混入类。保存并先测试，再修改工厂函数。

```bash
cd ~/project/structly
python3 -c "from tableformat import create_formatter; create_formatter('text')"
```

预期出现 `RuntimeError: Unknown format text`。由于还没有创建格式化器子类，注册表为空。将 `create_formatter` 替换为以下函数。

```python
def create_formatter(name, column_formats=None, upper_headers=False):
    if name not in ('text', 'csv', 'html'):
        raise ValueError('Unknown format %s' % name)
    if name not in TableFormatter._formats:
        __import__(f'{__package__}.formats.{name}')

    formatter_cls = TableFormatter._formats.get(name)
    if not formatter_cls:
        raise RuntimeError('Unknown format %s' % name)

    if column_formats:
        class formatter_cls(ColumnFormatMixin, formatter_cls):
            formats = column_formats

    if upper_headers:
        class formatter_cls(UpperHeadersMixin, formatter_cls):
            pass

    return formatter_cls()
```

第一项检查限制允许的模块名称。对于注册表中尚不存在的合法名称，`__import__` 会加载对应模块，并由其类定义触发注册。保存后，在新进程中检查键。

```bash
python3 -c "from tableformat.formatter import TableFormatter, create_formatter; print(sorted(TableFormatter._formats)); create_formatter('text').row(['IBM', 50, 91.1]); print(sorted(TableFormatter._formats))"
```

预期调用前为 `[]`，随后输出股票数据行，最后显示 `['text']`。如果第一个列表已经包含名称，请检查是否还残留导入语句。应在新进程中运行该命令，因为清空注册表不会重新加载缓存于 `sys.modules` 中的模块。
