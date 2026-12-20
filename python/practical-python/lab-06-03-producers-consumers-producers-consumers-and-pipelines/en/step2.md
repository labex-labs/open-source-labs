# Generator Pipelines

You can use this aspect of generators to set up processing pipelines (like Unix pipes).

_producer_ → _processing_ → _consumer_

Processing pipes have an initial data producer, some set of intermediate processing stages and a final consumer.

**producer** → _processing_ → _consumer_

```python
def producer():
    for item in (1, 2, 3):
        yield item
```

A producer can be a generator, a list or another iterable. Here, `yield` sends one number at a time into the pipeline.

_producer_ → _processing_ → **consumer**

```python
def consumer(s):
    for item in s:
        print(item)
```

Consumer is a for-loop. It gets items and does something with them.

_producer_ → **processing** → _consumer_

```python
def processing(s):
    for item in s:
        yield item * 2
```

Intermediate processing stages simultaneously consume and produce items. They might modify the data stream. They can also filter (discarding items).

_producer_ → _processing_ → _consumer_

```python
def producer():
    for item in (1, 2, 3):
        yield item

def processing(s):
    for item in s:
        yield item * 2

def consumer(s):
    for item in s:
        print(item)
```

Code to setup the pipeline

```python
a = producer()
b = processing(a)
consumer(b)  # Prints 2, 4, and 6 on separate lines
```

You will notice that data incrementally flows through the different functions.

For this exercise the `stocksim.py` program should still be running in the background. You're going to use the `follow()` function you wrote in the previous exercise.
