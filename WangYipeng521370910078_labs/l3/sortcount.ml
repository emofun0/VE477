let mergecount l1 l2 = 
  let rec helper l1 l2 cnt ls = 
    match l1, l2 with
    | [], [] -> (cnt, List.rev ls)
    | [], _ -> (cnt, List.rev (List.rev_append l2 ls))
    | _, [] -> (cnt, List.rev (List.rev_append l1 ls))
    | x::xr, y::yr -> 
      if x <= y then
        helper xr l2 cnt (x::ls)
      else
        helper l1 yr (cnt + List.length l1) (y::ls)
  in
  helper l1 l2 0 []

let split_n n l = 
  let hn = (n + 1) / 2 in
  let rec helper n la a1 a2 = 
    match la with
    | [] -> (List.rev a1, List.rev a2)
    | x::y when n > 0 -> helper (n - 1) y (x::a1) a2
    | x::y -> helper n y a1 (x::a2)
  in
  helper hn l [] []

let rec sortcount ls n = 
  match n with
  (* | 0 -> (0, ls) *)
  | 1 -> (0, ls)
  | n -> let (l1, l2) = split_n n ls in
    let (cnt1, l1) = sortcount l1 (List.length l1) in
    let (cnt2, l2) = sortcount l2 (List.length l2) in
    let (cnt, l) = mergecount l1 l2 in
    (cnt + cnt1 + cnt2, l)

let () = 
    let read = read_line () in
    let ls = List.map int_of_string (List.map String.trim(String.split_on_char ' ' read)) in
    let (cnt, sorted) = sortcount ls (List.length ls) in
    Printf.printf "%d\n[" cnt;
    List.iteri (fun i n ->
      Printf.printf "%d%s" n (if i < (List.length sorted) - 1 then ", " else "")
    ) sorted;
    Printf.printf "]\n"
