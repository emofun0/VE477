let rec qsort ls = 
    match ls with 
    | pivot :: nonpivots ->
      let smaller, larger = List.partition (fun x -> x < pivot) nonpivots in
      (qsort smaller) @ (pivot :: qsort larger)
    | [] -> []

let () = 
    let read = read_line () in
    let ls = List.map int_of_string (List.map String.trim(String.split_on_char ',' read)) in
    let sorted = qsort ls in
    let print = String.concat " " (List.map string_of_int sorted) in
    print_endline print
