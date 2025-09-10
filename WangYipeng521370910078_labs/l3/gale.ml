let get_index e l = 
  let rec helper i = function
    | [] -> -1
    | x :: y -> if x = e then i else helper (i + 1) y
  in helper 0 l

let gale_shapley n men women = 
  let pair = Array.make n (-1) in
  let free = Array.make n true in
  let next = Array.make n 0 in

  let rec a man = 
    if free.(man) then
      let woman = men.(man).(next.(man)) in 
        next.(man) <- next.(man) + 1;
        if pair.(woman) = -1 then (
          pair.(woman) <- man;
          free.(man) <- false;
        )
        else (
          let ex = pair.(woman) in
          if get_index man women.(woman) < get_index ex women.(woman) then (
            pair.(woman) <- man;
            free.(man) <- false;
            free.(ex) <- true;
            a ex
          )
          else
            a man
        )
  in
  let rec search () =
    let freer = Array.to_list free |> List.mapi (fun i f -> if f then Some i else None) |> List.filter_map Fun.id in
    match freer with 
    | [] -> ()
    | man :: _ -> a man; search ()
  in search ();
  Array.mapi (fun w m -> (m, w)) pair |> Array.to_list

let () = 
  let n = read_int () in
  let men = Array.init n (
    fun _ -> Array.init n (
      fun _ -> Scanf.scanf " %d" (fun x -> x)
    )
  ) in
  let women = Array.init n (
    fun _ -> List.init n (
      fun _ -> Scanf.scanf " %d" (fun x -> x)
    )
  ) in
  (* Array.iter (
    fun l -> Array.iter (Printf.printf "%d ") l;
    print_newline ()
  ) men; *)
  let matching = gale_shapley n men women in
  let matching = List.sort (fun (x1, y1) (x2, y2) -> compare x1 x2) matching in
  Printf.printf "[";
  List.iteri (fun i (m, w) ->
    Printf.printf "[%d, %d]%s" m w (if i < n - 1 then ", " else "")
  ) matching;
  Printf.printf "]\n";
