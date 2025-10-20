let filepath = "test_file"
let n = 3

let rec read_all_acc acc file =
  try
    let x = input_binary_int file in
    read_all_acc (x::acc) file
  with
    End_of_file -> acc
let read_all file = read_all_acc [] file

let rec split n lst =
  match n, lst with
  | 0, _ | _, [] -> ([], lst)
  | n, x :: xs ->
      let (taken, rest) = split (n - 1) xs in
      (x :: taken, rest)

type file_meta = {
  offsets : int array;
  disks : string array;
  fragment_size : int;
  name : string;
}

type meta_array = file_meta list

let split_fragments contents =
  let size = (List.length contents) / n in 
  let rec loop acc =
      match curr, rest = split size contents with
      let () = print_endline (String.concat " " (List.map string_of_int curr)) in
      loop (curr :: acc)
    with End_of_file ->
      List.rev acc
  in
  loop []

let () =
  let file = open_in_bin filepath in
  let contents = read_all file in
  let fragments = split_fragments contents in
  print_endline @@ String.concat "\n" (List.map (fun lst -> String.concat " " (List.map string_of_int lst)) fragments);
