# Используйте общие представления: меньше кода - лучше

Представления `detail()` (из раздела **Создание представлений для общедоступного интерфейса**) и `results()` очень короткие — и, как упоминалось выше, избыточны. Аналогично выглядит представление `index()`, которое отображает список опросов.

Эти представления представляют собой общий случай базовой веб-разработки: получение данных из базы данных в соответствии с параметром, переданным в URL, загрузка шаблона и возврат отрендеренного шаблона. Поскольку это так часто встречается, Django предоставляет сокращение, называемое системой «общих представлений».

Общие представления абстрагируют общие шаблоны настолько, что вам даже не нужно писать Python-код для создания приложения.

Преобразуем наше приложение с опросами для использования системы общих представлений, чтобы можно было удалить кучу нашего собственного кода. Для этого нам придется предпринять несколько шагов:

1. Преобразовать URL-конфигурацию.
2. Удалить некоторые старые, не нужные представления.
3. Ввести новые представления на основе общих представлений Django.

Дальше вы найдете подробности.

> Почему перемешивать код?

Обычно при разработке приложения Django вы сразу оцениваете, подходят ли для вашей задачи обобщённые представления. Если подходят, их используют с самого начала, чтобы в дальнейшем не пришлось переделывать код. В этом руководстве мы намеренно начали с более трудоёмкого способа написания представлений, чтобы сосредоточиться на основных понятиях.

Прежде чем пользоваться калькулятором, стоит освоить основы арифметики.

## Измените URL-конфигурацию

Сначала откройте конфигурацию URL в `polls/urls.py` и внесите следующие изменения.

```python
from django.urls import path

from . import views

app_name = "polls"
urlpatterns = [
    path("", views.IndexView.as_view(), name="index"),
    path("<int:pk>/", views.DetailView.as_view(), name="detail"),
    path("<int:pk>/results/", views.ResultsView.as_view(), name="results"),
    path("<int:question_id>/vote/", views.vote, name="vote"),
]
```

Обратите внимание, что во втором и третьем маршрутах имя параметра в строке пути изменилось с `<question_id>` на `<pk>`.

## Измените представления

Теперь удалим старые представления `index`, `detail` и `results` и заменим их обобщёнными представлениями Django. Откройте файл `polls/views.py` и измените его следующим образом.

```python
from django.http import HttpResponseRedirect
from django.shortcuts import get_object_or_404, render
from django.urls import reverse
from django.views import generic

from .models import Choice, Question


class IndexView(generic.ListView):
    template_name = "polls/index.html"
    context_object_name = "latest_question_list"

    def get_queryset(self):
        """Return the last five published questions."""
        return Question.objects.order_by("-pub_date")[:5]


class DetailView(generic.DetailView):
    model = Question
    template_name = "polls/detail.html"


class ResultsView(generic.DetailView):
    model = Question
    template_name = "polls/results.html"


def vote(request, question_id):
    ...  # same as above, no changes needed.
```

Здесь используются два обобщённых представления — `~django.views.generic.list.ListView` и `~django.views.generic.detail.DetailView`. Первое отвечает за отображение списка объектов, второе — за страницу с подробной информацией об объекте определённого типа.

- Каждому обобщённому представлению нужно знать, с какой моделью оно работает. Её указывают в атрибуте `model`.
- Обобщённое представление `~django.views.generic.detail.DetailView` ожидает, что полученное из URL значение первичного ключа будет называться `"pk"`. Поэтому мы заменили `question_id` на `pk` в маршрутах для обобщённых представлений.

По умолчанию обобщённое представление `~django.views.generic.detail.DetailView` использует шаблон `<app name>/<model name>_detail.html`. В нашем случае это шаблон `"polls/question_detail.html"`. Атрибут `template_name` позволяет указать имя шаблона вместо автоматически созданного имени. Мы также задаём `template_name` для представления результатов `results`, чтобы страница результатов и страница с подробностями выглядели по-разному, хотя обе используют `~django.views.generic.detail.DetailView`.

Аналогично обобщённое представление `~django.views.generic.list.ListView` по умолчанию использует шаблон `<app name>/<model name>_list.html`. С помощью `template_name` мы указываем представлению `~django.views.generic.list.ListView` использовать уже существующий шаблон `"polls/index.html"`.

В предыдущих частях руководства шаблоны получали контекст с переменными `question` и `latest_question_list`. Для `DetailView` переменная `question` создаётся автоматически. Мы используем модель Django (`Question`), поэтому Django может определить подходящее имя переменной контекста. Однако для `ListView` автоматически создаётся переменная `question_list`. Чтобы изменить это имя, в атрибуте `context_object_name` указываем `latest_question_list`. Можно было бы изменить шаблоны с учётом новых имён по умолчанию, но гораздо проще указать Django нужное имя переменной.

Запустите сервер и поработайте с новой версией приложения опросов на основе обобщённых представлений.
