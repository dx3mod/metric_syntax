# metric_syntax

It's not a real library, but a demonstration of the [Extension literals] and [Constant Rewriting] features of the [ppxlib] library for preprocessing OCaml syntax.

```ocaml
utop # 5m;; 
- : Metric.Meter.t = 5
```

```ocaml
utop # Metric.Meter.(1m + 10m);;
- : Metric.Meter.t = 11
```

[Extension literals]: https://ocaml.org/manual/5.4/extensionsyntax.html#ss:extension-literals
[Constant Rewriting]: https://ocaml-ppx.github.io/ppxlib/ppxlib/writing-ppxs.html#constant-rewriting
[ppxlib]: https://github.com/ocaml-ppx/ppxlib