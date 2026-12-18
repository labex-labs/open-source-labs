# 注册蓝图

接下来，我们会将蓝图注册到我们的应用程序中。

```python
# flaskr/__init__.py

def create_app():
    app = ...
    # existing code omitted

    # import and register the blueprint from the factory using app.register_blueprint()
    from . import blog
    app.register_blueprint(blog.bp)
    app.add_url_rule('/', endpoint='index')

    return app
```
