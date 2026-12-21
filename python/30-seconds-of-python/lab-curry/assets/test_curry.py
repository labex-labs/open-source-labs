import sys
import unittest

sys.path.insert(0, "/home/labex/project")
from curry import curry


class TestCurry(unittest.TestCase):
    def test_reuses_bound_argument(self):
        def add(a, b):
            return a + b

        curried_add = curry(add, 2)
        self.assertTrue(callable(curried_add))
        self.assertEqual(curried_add(3), 5)
        self.assertEqual(curried_add(8), 10)

    def test_preserves_argument_order(self):
        def collect(*values):
            return values

        bound = curry(collect, "a", "b")
        self.assertEqual(bound("c", "d"), ("a", "b", "c", "d"))

    def test_no_bound_arguments(self):
        self.assertEqual(curry(pow)(2, 3), 8)

    def test_defers_call_when_all_arguments_are_bound(self):
        calls = []
        append = curry(calls.append, "item")
        self.assertEqual(calls, [])
        append()
        self.assertEqual(calls, ["item"])


if __name__ == "__main__":
    unittest.main()
