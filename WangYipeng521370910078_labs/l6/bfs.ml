let add_edge g u v =
  if Hashtbl.mem g u then
    let n = Hashtbl.find g u in
    Hashtbl.replace g u (List.rev (v::(List.rev n)))
  else
    Hashtbl.add g u [v]

let read_sparse_graph () =
  let num_edge = read_int () in
  let edges = List.init num_edge (
    fun _ -> Scanf.scanf "%d %d\n" (
      fun u v -> (u, v)
    )
  ) in
  let g = Hashtbl.create num_edge in
  List.iter (
    fun (u, v) -> 
      add_edge g u v;
      add_edge g v u
  ) edges;
  Hashtbl.fold (fun k v p -> (k, v) :: p) g []

let bfs g s = 
  let visited = Hashtbl.create (List.length g) in
  let q = Queue.create () in
  let rec visit ls =
    if Queue.is_empty q then 
      List.rev ls
    else 
      let n = Queue.pop q in
      if Hashtbl.mem visited n then 
        visit ls
      else 
        let neighbor = List.assoc n g in
        List.iter (
          fun n ->
            if not (Hashtbl.mem visited n) then
              Queue.push n q
        ) neighbor;
        Hashtbl.add visited n true;
        visit (n :: ls)
  in
  Queue.push s q;
  visit []

let () =
  let g = read_sparse_graph () in
  let path = bfs g 0 in
  List.iter (
    fun x -> Printf.printf "%d " x
  ) path;
  print_newline ()


