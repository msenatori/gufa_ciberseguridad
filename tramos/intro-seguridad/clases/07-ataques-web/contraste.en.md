---
original: 39e607ab7230
---
Help allowed: No help. Use your predictions and choose a single route: the two local outputs or their paper equivalent.

# The two outputs

## 8. Contrast the representations (15 min)

**Fictional case.** On the local route, use the same lab folder, offline and without changing the data. Running the commands and taking a first look take about three minutes. Spend the rest of the step pointing out the differences and justifying what they show. You are only going to read text; do not paste it into another tool.

The program prints its labels in Spanish: `Concatenada` (concatenated), `Respuesta de SQLite` (SQLite's answer), `rechazo` (rejection), `Plantilla` (template), `Parámetro` (parameter), `Cantidad` (count), `Filas del catálogo` (rows in the catalog), `Literal` and `Codificado` (encoded).

**Collection.** Before running or uncovering the first output, reread your prediction and write down what count would contradict it. If you are working on the computer, run `python3 comparar.py coleccion`. If you are working on paper, uncover only these lines:

```text
Concatenada: SELECT COUNT(*) FROM catalogo WHERE coleccion = 'D'Ávila'
Respuesta de SQLite: rechazo (near "Ávila": syntax error)
Plantilla: SELECT COUNT(*) FROM catalogo WHERE coleccion = ?
Parámetro: D'Ávila
Cantidad: 2
Filas del catálogo: 3
```

SQLite is a database that, in this example, lives in memory, with the three notebooks from the prediction. Before the queries, the program puts it in read-only mode. The first line is the concatenated query, that is, one built by pasting fragments of text together. The program passes it to the database, and the second line is the database's answer: it rejects the query because of a syntax error near “Ávila”. The third line is the template that asks to count the rows of the given collection. Circle the marks on the first line and connect the `?` sign with the value on the fourth. Contrast the count with the catalog and with the last line. Where is the whole name kept as data? What does the rejection tell you about where the value ended for the database? With another value, the pasted text might not fail and might ask for something else: what does this error not allow you to conclude?

**Note.** Before running or uncovering the second output, reread which signs you marked. If you are working on the computer, run `python3 comparar.py nota`. On paper, uncover the rest now:

```text
Literal: Papel & tinta: quedan < 20
Codificado: Papel &amp; tinta: quedan &lt; 20
```

Draw a line between each sign that changed and the sequence that represents it. What would you keep as original data, and what would you use when composing the text of the paragraph? Explain what you did not see a browser do.

In the result for this step, save, for each errand, prediction, command or printed line, observation, decision and limit. Do not use these examples as if they were reports from the shop.

**To pick up again:** set aside a line for what you still need to know about the pickup page. Now you can open the third envelope.

**References.** Python Software Foundation, [sqlite3, Cursor.execute](https://docs.python.org/3/library/sqlite3.html#sqlite3.Cursor.execute), to locate the parameters, and [html.escape](https://docs.python.org/3/library/html.html#html.escape), to contrast the signs. Both in English. Links only. Our own examples, data and outputs.
