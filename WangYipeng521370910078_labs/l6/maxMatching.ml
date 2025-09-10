let add_edge g u v c =
  if Hashtbl.mem g u then
    let n = Hashtbl.find g u in
    Hashtbl.replace g u (List.rev ((v, c)::(List.rev n)))
  else
    Hashtbl.add g u [(v, c)]

let read_sparse_graph () =
  let num_vertice = read_int () in
  let num_edge = read_int () in
  let edges = List.init num_edge (
    fun _ -> Scanf.scanf "%s %s\n" (
      fun u v -> (u, v)
    )
  ) in
  let begins = Hashtbl.create num_vertice in
  let ends = Hashtbl.create num_vertice in
  List.iter (
    fun (u, v) ->
      Hashtbl.replace begins u ();
      Hashtbl.replace ends v ();
  ) edges;
  let g = Hashtbl.create (num_edge + num_vertice) in
  List.iter (
    fun (u, v) -> 
      add_edge g u v 1;
      add_edge g v u 0;
  ) edges;
  Hashtbl.iter (
    fun u _ ->
      add_edge g "super_source" u 1;
      add_edge g u "super_source" 0;
  ) begins;
  Hashtbl.iter (
    fun v _ ->
      add_edge g v "super_sink" 1;
      add_edge g "super_sink" v 0;
  ) ends;
  (g, "super_source", "super_sink")

let bfs g source sink =
  let visited = Hashtbl.create (Hashtbl.length g) in
  let q = Queue.create () in
  let parent = Hashtbl.create (Hashtbl.length g) in
  Queue.push source q;
  Hashtbl.add visited source true;
  let rec visit () =
    if Queue.is_empty q then None
    else
      let node = Queue.pop q in
      if node = sink then Some parent
      else
        let neighbor = Hashtbl.find g node in
        List.iter (fun (n, capacity) ->
          if not (Hashtbl.mem visited n) && capacity > 0 then begin
            Queue.push n q;
            Hashtbl.add visited n true;
            Hashtbl.add parent n node;
          end
        ) neighbor;
        visit ()
  in
  visit ()

let update_graph g p sink min_c = 
  let rec update_n cur = 
    if Hashtbl.mem p cur then
    let parent = Hashtbl.find p cur in
      let update a b =
        let neighbor = Hashtbl.find g a in
        let updated = List.map (
          fun (n, c) ->
            if n = b then (n, c - min_c) else (n, c)
        ) neighbor in
        Hashtbl.replace g a updated
      in
      let add_reverse a b =
        let neighbor = Hashtbl.find g b in
        if List.exists (fun (n, _) -> n = a) neighbor then
          let updated = List.map (
            fun (n, c) ->
              if n = b then (n, c + min_c) else (n, c)
          ) neighbor in
          Hashtbl.replace g b updated
        else
          Hashtbl.replace g b ((a, min_c) :: neighbor)
      in
      update parent cur;
      add_reverse parent cur;
      update_n parent
  in
  update_n sink

let rec find_min cur min_cap source p g=
  if cur = source then min_cap
  else
    let parent = Hashtbl.find p cur in
    let neighbor = Hashtbl.find g parent in
    let c = List.assoc cur neighbor in
    find_min parent (min min_cap c) source p g

let edmonds_karp g source sink =
  let res_g = Hashtbl.copy g in
  let max_flow = ref 0 in
  let rec augment () =
    match bfs res_g source sink with
    | None -> ()
    | Some p ->
        let cmin = find_min sink max_int source p g in
        max_flow := !max_flow + cmin;
        update_graph res_g p sink cmin;
        augment ()
  in
  augment ();
  !max_flow

let () =
  let g, source, sink = read_sparse_graph () in
  let max_flow = edmonds_karp g source sink in
  Printf.printf "%d\n" max_flow
