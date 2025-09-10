type task = { s: int; t: int; h: int }

let print_timeline timeline = 
  let rec helper = function
    | [] -> ()
    | (start, end_) :: rest ->
        Printf.printf "[%d, %d] " start end_;
        helper rest
  in
  helper timeline;
  Printf.printf "\n"

(* Subtract a time slot [s, t] from a timeline *)
let subtract timeline (s, t) =
  let rec helper acc = function
    | [] -> List.rev acc
    | (start, end_) as slot :: rest ->
      if end_ <= s || start >= t then helper (slot :: acc) rest
      else if start < s && end_ > t then
        helper ((start, s) :: (t, end_) :: acc) rest
      else if start < s then helper ((start, s) :: acc) rest
      else if end_ > t then helper ((t, end_) :: acc) rest
      else helper acc rest
  in
  helper [] timeline

(* Distribute the special task into the free time slots and return the earliest finish time *)
let rec distribute timeline remaining_time =
  match timeline with
  | [] -> failwith "No enough time slots"
  | (s, t) :: rest ->
      let available_time = t - s in
      if remaining_time <= available_time then s + remaining_time
      else distribute rest (remaining_time - available_time)

(* The main algorithm to calculate the earliest finish time for the special task *)
let find_earliest_finish_time p h tasks special_task_time =
  (* Start with a fully free timeline [0, inf] *)
  let timeline = [(0, max_int)] in
  (* Try all combinations of skipping two tasks with difficulty sum <= h *)
  let best_finish_time = ref (max_int) in
  let timeline_after_subtraction = ref timeline in
  for i = 0 to p - 1 do
    let task1 = tasks.(i) in
    timeline_after_subtraction := subtract !timeline_after_subtraction (task1.s, task1.t)
  done;
  timeline_after_subtraction := List.rev !timeline_after_subtraction;
  (* print_timeline !timeline_after_subtraction; *)
  let finish_time = distribute !timeline_after_subtraction special_task_time in
  best_finish_time := min !best_finish_time finish_time;

  for i = 0 to p - 1 do
    let timeline_after_subtraction1 = ref timeline in
    let task1 = tasks.(i) in
    if task1.h <= h then begin
      (* Printf.printf "Delete task %d:\n" i; *)
      for j = 0 to p - 1 do
        if j <> i then
        let task = tasks.(j) in
          timeline_after_subtraction1 := subtract !timeline_after_subtraction1 (task.s, task.t)
      done;
      timeline_after_subtraction1 := List.rev !timeline_after_subtraction1;
      (* print_timeline !timeline_after_subtraction1; *)
      let finish_time = distribute !timeline_after_subtraction1 special_task_time in
      best_finish_time := min !best_finish_time finish_time;
    end
  done;

  for i = 0 to p - 1 do
    for j = i + 1 to p - 1 do
      let timeline_after_subtraction2 = ref timeline in
      let task1 = tasks.(i) in
      let task2 = tasks.(j) in
      if task1.h + task2.h <= h then begin
        (* Printf.printf "Delete task %d and %d:\n" i j; *)
        for k = 0 to p - 1 do
          if k <> i && k <> j then
          let task = tasks.(k) in
            timeline_after_subtraction2 := subtract !timeline_after_subtraction2 (task.s, task.t)
        done;
        timeline_after_subtraction2 := List.rev !timeline_after_subtraction2;
        (* print_timeline !timeline_after_subtraction2; *)
        let finish_time = distribute !timeline_after_subtraction2 special_task_time in
        best_finish_time := min !best_finish_time finish_time;
      end
    done;
  done;

  !best_finish_time

(* Test the function *)
let () =
  let p, h = Scanf.scanf "%d %d\n" (fun p h -> (p, h)) in
  let tasks = Array.init p (fun _ ->
    Scanf.scanf "%d %d %d\n" (fun s t h -> { s; t; h })
  ) in
  let special_task_num = Scanf.scanf "%d\n" (fun t -> t) in
  for _ = 0 to special_task_num - 2 do
    let special_task_time = Scanf.scanf "%d\n" (fun t -> t) in
    let result = find_earliest_finish_time p h tasks special_task_time in
    Printf.printf "%d\n" result
  done;
  let special_task_time = Scanf.scanf "%d" (fun t -> t) in
  let result = find_earliest_finish_time p h tasks special_task_time in
  Printf.printf "%d\n" result
