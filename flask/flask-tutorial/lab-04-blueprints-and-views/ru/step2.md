# Зарегистрируйте блюпринт

После создания блюпринта нам нужно зарегистрировать его в нашем приложении. Это делается в функции-фабрике приложения в `flaskr/__init__.py`.

```python
# flaskr/__init__.py

def create_app():
    app = ...
    # existing code omitted

    # Import and register the blueprint
    from . import auth
    app.register_blueprint(auth.bp)

    return app
```
