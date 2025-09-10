let scramble_search ls k =
  let shuffle ls =
    let arr = Array.of_list ls in
    for i = Array.length arr - 1 downto 1 do
      let j = Random.int (i + 1) in
      let tmp = arr.(i) in
      arr.(i) <- arr.(j);
      arr.(j) <- tmp;
    done;
    Array.to_list arr
  in

  let shuffled_ls = shuffle ls in
    let rec search leftLs num =
      match leftLs with
      | [] -> -1
      | x :: xs -> 
        if x = k then
          num
        else
          search xs (num + 1)
    in
    search shuffled_ls 0

(* let () = 
    Random.self_init ();
    let read = read_line () in
    let ls = List.map int_of_string (List.map String.trim(String.split_on_char ',' read)) in
    let item = read_int () in
    let index = scramble_search ls item in
    Printf.printf "%d\n" (index+1) *)
