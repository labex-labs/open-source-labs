# Ein Balkendiagramm erstellen

Wir können Matplotlib auch verwenden, um ein Balkendiagramm zu erstellen. In diesem Beispiel erstellen wir ein Balkendiagramm, das die Anzahl von verkauftem Äpfeln, Bananen und Orangen zeigt.

```python
import matplotlib.pyplot as plt

# data to plot
apples = 10
bananas = 15
oranges = 5

# creating the bar plot
plt.bar(["Apples", "Bananas", "Oranges"], [apples, bananas, oranges])

# setting the title
plt.title("Simple Bar Plot")

# setting the x-axis label
plt.xlabel("Fruits")

# setting the y-axis label
plt.ylabel("Quantity")

# displaying the plot
plt.show()
```
