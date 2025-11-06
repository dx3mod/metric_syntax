open Ppxlib

let make_metric_rule ~lit f =
  let rewriter loc s =
    let num_node = Ast_builder.Default.eint ~loc (int_of_string s) in
    f loc num_node
  in

  Context_free.Rule.constant Context_free.Rule.Constant_kind.Integer lit
    rewriter

let meter_rule =
  make_metric_rule ~lit:'m' @@ fun loc num_node ->
  [%expr Metric.Meter.of_int [%e num_node]]

let () = Driver.register_transformation ~rules:[ meter_rule ] "metric"
