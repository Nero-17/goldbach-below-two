"""Check the rational arithmetic of the twelve-band comparison."""
from fractions import Fraction


def coefficient(value):
    return Fraction(str(value))


single_rows = list(map(coefficient, (
    "5.618249570873", "1.558354966304", "2.475716928889", ".790796613276",
    ".193539507192", ".210862935661", "1.125659394874", ".580982083253",
    ".643584138763", ".785111263985", ".375874374503", "1.917790844903154",
)))
single_numerators = (99, 81, 72, 72, 72, 63, 63, 54, 54, 54, 45, 27)
pair_rows = Fraction(97605990120349629, 2800000000000000)
first_rows = 18 * coefficient("12.902199299392") + pair_rows
first_rows -= sum(Fraction(a, 7) * u for a, u in zip(single_numerators, single_rows))
assert first_rows > coefficient("96.6738024215331306")
mass = coefficient("7.66429943861507")
row_sum = coefficient("96.6738024215331306") - coefficient("4.159505691840")
roundoff = Fraction(1, 10**99)
contraction = 1 - Fraction(1, 10**7)
for fifth_numerator, price, lower_term, exponent, before, after in (
        (57457447860020, "6.66120", "2.30338140", ".7077", ".00037139", ".00036139"),
        (18547265365287, "6.66985", "2.29969828", ".708371", ".00001863", ".00000863"),
        (18547265365287, "6.66985", "2.29969828", ".7084", ".00029168", ".00028")):
    price, lower_term, exponent, before, after = map(
        coefficient, (price, lower_term, exponent, before, after))
    tree = coefficient("6.701392506") - coefficient(".02744218029")
    tree -= Fraction(fifth_numerator, 2**52)
    assert tree * (1 + roundoff) / contraction + roundoff < price
    assert (row_sum - price * mass) / 18 > lower_term
    v = (1 - exponent) / (1 + exponent)
    logarithm = sum(2 * v**(2*j+1) / (2*j+1) for j in range(24))
    logarithm += 2 * v**49 / (49*(1-v*v))
    comparison = lower_term - price * logarithm
    assert comparison > before
    assert comparison - coefficient(".00001") > after
print("Fine and coarse tree prices and all three count bounds verified.")
