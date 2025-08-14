# Feature-Output Pairing and Table Processing in MeTTa

## Overview
This project implements a table-processing pipeline in **MeTTa** to handle feature selection data for machine learning experiments. The main goal is to:

1. **Transpose only feature columns** of a dataset table.
2. **Pair each feature value with its corresponding output value**, without transposing the output column.
3. Produce a nested `Cons` structure that clearly links features to outputs.

This allows easier downstream processing, such as mutual information calculations or feature selection, while keeping the output labels aligned with each feature value.

---

## Motivation
In classical feature selection tasks, it is often necessary to analyze relationships between features and the output variable. Directly transposing all columns can misalign feature values with outputs.  

The purpose of this implementation is to:

- Keep the **output column intact**.
- Allow easy **pairing of each feature value with its corresponding output value**.
- Maintain the functional programming style of MeTTa for experimentation and research.
  
This approach is particularly useful when working with **binary datasets** and preparing data for mutual information or other feature relevance metrics.

---

## Key Features
- **Transpose only feature columns** while leaving output untouched.
- **Pairing** of feature values with output values.
- Fully implemented in MeTTa, using functional constructs like `Cons`, `Nil`, and `map`.
- Outputs a structured nested list of feature-value/output-value pairs suitable for ML preprocessing.

---


