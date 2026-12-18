# 为实现更好的代码组织进行模块拆分

本步骤将把格式化模块改成一个包，同时保持调用方的导入路径稳定。

随着 Python 项目扩大，单个模块文件可能变得很大，并包含多个相关但不同的组件。此时可以将模块拆分为包含子模块的包，以便整理代码、简化维护并提高扩展性。

## 了解当前结构

`tableformat.py` 是一个较大的模块，其中包含多个格式化器类，分别用不同方式格式化数据：

- `TableFormatter` 是基类。`TableFormatter` 定义其他格式化器继承并实现的基本结构和方法，所有格式化器类都继承自 `TableFormatter`。`TableFormatter` 规定了格式化器的共同接口。
- `TextTableFormatter` 将数据格式化为纯文本。
- `CSVTableFormatter` 将数据格式化为 CSV（逗号分隔值）格式。
- `HTMLTableFormatter` 将数据格式化为 HTML（超文本标记语言）格式。

我们会将 `tableformat.py` 模块整理成 `tableformat` 包，并在 `formats` 子包中为不同的格式化器分别创建文件，使代码更模块化且更易管理。

## 步骤 1：检查模块

每次测试都使用新的 Python 进程，避免重复使用之前导入的模块。

```bash
cd ~/project/structly
ls tableformat.py
```

## 步骤 2：创建新的包结构

创建 `tableformat` 目录，并在其中创建 `formats` 子目录。

```bash
mkdir -p tableformat/formats
```

`mkdir` 命令用于创建目录。`-p` 选项会按需创建所有父目录，因此如果 `tableformat` 尚不存在，命令会先创建它，再创建其中的 `formats`。

## 步骤 3：移动并重命名原文件

将原来的 `tableformat.py` 移入新目录并重命名为 `formatter.py`。

```bash
mv tableformat.py tableformat/formatter.py
```

`mv` 命令用于移动或重命名文件。此命令会将文件移到 `tableformat` 目录，并命名为 `formatter.py`。

## 步骤 4：将代码拆分到不同文件

现在为每种格式化器创建文件，并将相应代码移入其中。

### 1. 创建基础格式化器文件

打开刚移动的 `tableformat/formatter.py`，将其全部内容替换为以下精简实现。该实现涵盖测试所需的三种简单输出格式，不包含原有的可选格式参数。

```python
# Base TableFormatter class and utility functions

__all__ = ['TableFormatter', 'print_table', 'create_formatter']

class TableFormatter:
    def headings(self, headers):
        '''
        Emit table headings.
        '''
        raise NotImplementedError()

    def row(self, rowdata):
        '''
        Emit a single row of table data.
        '''
        raise NotImplementedError()

def print_table(objects, columns, formatter):
    '''
    Make a nicely formatted table from a list of objects and attribute names.
    '''
    formatter.headings(columns)
    for obj in objects:
        rowdata = [getattr(obj, name) for name in columns]
        formatter.row(rowdata)

def create_formatter(fmt):
    '''
    Create an appropriate formatter given an output format name.
    '''
    if fmt == 'text':
        from .formats.text import TextTableFormatter
        return TextTableFormatter()
    elif fmt == 'csv':
        from .formats.csv import CSVTableFormatter
        return CSVTableFormatter()
    elif fmt == 'html':
        from .formats.html import HTMLTableFormatter
        return HTMLTableFormatter()
    else:
        raise ValueError(f'Unknown format {fmt}')
```

`__all__` 指定使用 `from module import *` 时导入的符号。本例只公开 `TableFormatter`、`print_table` 和 `create_formatter`。在说明通配符导入行为时，`from module import *` 表示该导入形式。

`TableFormatter` 是其他格式化器类的基类，定义由子类实现的 `headings` 和 `row` 两个方法。子类还会分别重写 `headings` 和 `row`，以提供自己的表头与行输出。 其中 `headings` 负责表头，`row` 负责数据行。

`print_table` 接收对象列表、列名列表和格式化器对象，并以指定格式打印数据。

`create_formatter` 根据格式名称创建并返回相应的格式化器对象。

完成修改后保存并退出文件。

### 2. 创建文本格式化器

```bash
touch tableformat/formats/text.py
```

该文件只添加 `TextTableFormatter` 类。

```python
# Text formatter implementation

__all__ = ['TextTableFormatter']

from ..formatter import TableFormatter

class TextTableFormatter(TableFormatter):
    '''
    Emit a table in plain-text format
    '''
    def headings(self, headers):
        print(' '.join('%10s' % h for h in headers))
        print(('-'*10 + ' ')*len(headers))

    def row(self, rowdata):
        print(' '.join('%10s' % d for d in rowdata))
```

`__all__` 表示通配符导入时只公开 `TextTableFormatter`。`from ..formatter import TableFormatter` 会从父目录的 `formatter.py` 导入基类。`TextTableFormatter` 继承基类并实现 `headings` 和 `row`，以纯文本格式输出数据。

完成修改后保存并退出。

### 3. 创建 CSV 格式化器

```bash
touch tableformat/formats/csv.py
```

该文件只添加 `CSVTableFormatter` 类。

```python
# CSV formatter implementation

__all__ = ['CSVTableFormatter']

from ..formatter import TableFormatter

class CSVTableFormatter(TableFormatter):
    '''
    Output data in CSV format.
    '''
    def headings(self, headers):
        print(','.join(headers))

    def row(self, rowdata):
        print(','.join(str(d) for d in rowdata))
```

与上一步类似，这段代码设置 `__all__`、导入 `TableFormatter`，并实现以 CSV 格式生成表头和数据行的方法。

完成修改后保存并退出。

### 4. 创建 HTML 格式化器

```bash
touch tableformat/formats/html.py
```

该文件只添加 `HTMLTableFormatter` 类。

```python
# HTML formatter implementation

__all__ = ['HTMLTableFormatter']

from ..formatter import TableFormatter

class HTMLTableFormatter(TableFormatter):
    '''
    Output data in HTML format.
    '''
    def headings(self, headers):
        print('<tr>', end='')
        for h in headers:
            print(f'<th>{h}</th>', end='')
        print('</tr>')

    def row(self, rowdata):
        print('<tr>', end='')
        for d in rowdata:
            print(f'<td>{d}</td>', end='')
        print('</tr>')
```

这里同样声明 `__all__`、导入基类，并实现以 HTML 格式输出表头和数据行的方法。

完成修改后保存并退出。

## 步骤 5：创建包初始化文件

Python 使用 `__init__.py` 标记包目录。请在 `tableformat` 和 `formats` 两个目录中各创建该文件。创建 `__init__.py` 后，包初始化文件会控制包级导出。

### 1. 为 tableformat 包创建初始化文件

```bash
touch tableformat/__init__.py
```

将以下内容添加到文件中：

```python
# Re-export the original symbols from tableformat.py
from .formatter import create_formatter, print_table

__all__ = ['create_formatter', 'print_table']
```

这些声明会在包级别公开 `create_formatter` 和 `print_table`。具体格式化器类仍保留在各自模块中。

完成修改后保存并退出。

### 2. 为 formats 包创建初始化文件

```bash
touch tableformat/formats/__init__.py
```

此文件可以留空，也可以加入简短的文档字符串：

```python
'''
Format implementations for different output formats.
'''
```

该文档字符串简要说明 `formats` 包的用途。

完成修改后保存并退出。

## 步骤 6：测试新结构

创建一个简单测试，验证变更有效。

```bash
cd ~/project
touch test_tableformat.py
```

将以下内容添加到 `test_tableformat.py`：

```python
# Test the tableformat package restructuring

from structly import *

# Create formatters of each type
text_fmt = create_formatter('text')
csv_fmt = create_formatter('csv')
html_fmt = create_formatter('html')

# Define some test data
class TestData:
    def __init__(self, name, value):
        self.name = name
        self.value = value

# Create a list of test objects
data = [
    TestData('apple', 10),
    TestData('banana', 20),
    TestData('cherry', 30)
]

# Test text formatter
print("\nText Format:")
print_table(data, ['name', 'value'], text_fmt)

# Test CSV formatter
print("\nCSV Format:")
print_table(data, ['name', 'value'], csv_fmt)

# Test HTML formatter
print("\nHTML Format:")
print_table(data, ['name', 'value'], html_fmt)
```

这段测试代码从 `structly` 包导入所需函数和类，创建三种格式化器，定义测试数据，并分别用文本、CSV 和 HTML 格式打印数据。

保存并退出文件，然后运行测试：

```bash
python3 test_tableformat.py
```

预期能看到相同数据分别以三种格式输出。如果结果符合预期，说明代码结构调整成功。这些简单示例使用固定样本值。对于任意文本，使用 CSV 编写器处理引号，并在渲染 HTML 前转义特殊字符。
