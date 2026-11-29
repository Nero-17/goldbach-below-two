"""Final comparison in the paper. Run with Python 3; no third-party packages."""
from fractions import Fraction as Q


def log_reciprocal_bounds(b):
    z = (1 - b) / (1 + b)
    lower = 2 * sum(z**j / j for j in range(1, 46, 2))
    return lower, lower + 2 * z**47 / (47 * (1 - z*z))


def excluded_bound(log_value):
    return (Q("6.76099103") * (log_value + Q("5.4e-50")) / (1 - Q("1e-7"))
            + Q("2e-8") - Q(".0000036029") - Q("1.30e-8"))


def compare():
    fifth = Q(202907752939207, 10**17) + Q(317417617943506443189, 2**79)
    total = (Q(205974261198406510957, 10**20) + (fifth - Q(".002316958862")) / 5
             + Q(66575405609 + 31233587198, 10**15) - Q(".00001"))
    assert total > Q("2.05987786939020877659")
    for tick, left, right in [(737365561, -2760755652, -2760755651),
                              (737365562, 6408362163, 6408362164)]:
        b = Q(tick, 10**9)
        assert Q(2, 3) <= b <= Q(".73764")
        assert b / (1 + b) < Q(".424508")
        low_log, high_log = log_reciprocal_bounds(b)
        low = total - excluded_bound(high_log)
        high = total - excluded_bound(low_log)
        assert Q(left, 10**18) < low < high < Q(right, 10**18)
        if tick == 737365562:
            assert excluded_bound(high_log) < Q("2.059877862981846614")
            assert low > Q("6.408362e-9")
        print(f"b = {b} : ({left}, {right}) * 10^-18")
    low_log, _ = log_reciprocal_bounds(Q(7, 10))
    assert total - excluded_bound(low_log) < Q("-.35159")


if __name__ == "__main__":
    compare()
