let random_search ls k =
  let n = List.length ls in
  let rec search num =
    if num > 3 * n then -1
    else
      let i = Random.int n in 
      if List.nth ls i = k then
        i
      else
        search (num + 1)
  in
  search 0

(* let () = 
    let read = read_line () in
    let ls = List.map int_of_string (List.map String.trim(String.split_on_char ',' read)) in
    let item = read_int () in
    let index = random_search ls item in
    Printf.printf "%d\n" (index+1) *)
