let generate1000000 =
  let rec g ls n = 
    if n = 0 then ls
    else g ((Random.int 100) :: ls) (n - 1)
  in
  g [] 1000000
let compare fn =
  let target = Random.int 100 in
  let ls = generate1000000 in
  let startt = Unix.gettimeofday () in
  let result = fn ls target in
  Printf.printf "%d\n" result;
  let endt = Unix.gettimeofday () in
  endt -. startt

let run () =
  let rpt = 1000 in
  let timelist1 = ref [] in
  let timelist2 = ref [] in
  let timelist3 = ref [] in
  for i = 1 to rpt do
    Printf.printf "Test %d...\n" i;
    let time1 = compare RandomSearch.random_search in
    let time2 = compare LinearSearch.linear_search in
    let time3 = compare ScrambleSearch.scramble_search in
    timelist1 := time1 :: !timelist1;
    timelist2 := time2 :: !timelist2;
    timelist3 := time3 :: !timelist3;
  done;
  let avg ls = 
    let sum = List.fold_left (+.) 0.0 ls in
    sum /. (float_of_int (List.length ls))
  in
  Printf.printf "Average time for random search: %.6f seconds.\n" (avg !timelist1);
  Printf.printf "Average time for linear search: %.6f seconds.\n" (avg !timelist2);
  Printf.printf "Average time for scramble search: %.6f seconds.\n" (avg !timelist3)

let () =
  Random.self_init ();
  run ()
