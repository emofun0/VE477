let linear_search ls k =
  let rec search leftLs num =
    match leftLs with
    | [] -> -1
    | x :: xs -> 
      if x = k then
        num
      else
        search xs (num + 1)
  in
  search ls 0

(* let () = 
    let read = read_line () in
    let ls = List.map int_of_string (List.map String.trim(String.split_on_char ',' read)) in
    let item = read_int () in
    let index = linear_search ls item in
    Printf.printf "%d\n" (index+1) *)
