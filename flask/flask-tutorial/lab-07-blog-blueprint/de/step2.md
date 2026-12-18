# Registriere das Blueprint

Als nächstes registrieren wir das Blueprint in unserer Anwendung.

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
