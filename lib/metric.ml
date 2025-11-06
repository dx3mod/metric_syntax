module Meter : sig
  type t

  val of_int : int -> t
  val ( + ) : t -> t -> t
  val pp : Format.formatter -> t -> unit
end = struct
  type t = int

  let of_int = Fun.id
  let ( + ) = ( + )
  let pp = Format.pp_print_int
end
