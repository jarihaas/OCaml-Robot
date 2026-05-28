open Graphics
open Utility
open Robot

let port = "/dev/ttyACM0"


let () =
  open_graph (Printf.sprintf " %dx%d" 1280 270);
  set_window_title "OCaml Robot";

  let robot = new robot_obj in

  (* Comunicação *)
  let fd = Unix.openfile port [Unix.O_RDWR; Unix.O_NOCTTY] 0 in  
  let buf = Bytes.make 1 'a' in
  ignore (Unix.write fd buf 0 1);


  let rec loop () =
    clear_graph ();

    robot#draw_arm;

    let (x1, y1) = robot#get_p1 in
    let (x2, y2) = robot#get_p2 in
    let (x3, y3) = robot#get_p3 in

    set_color black;

    moveto (int_of_float (x1 *. 20.) + 10)
           (int_of_float (y1 *. 20.) + 10);
    draw_string (Printf.sprintf "\\epsilon %.2f" robot#get_epsilon);

    moveto (int_of_float (x2 *. 40.) + 10)
           (int_of_float (y2 *. 40.) + 10);
    draw_string (Printf.sprintf "\\iota %.2f" robot#get_iota);

    moveto (int_of_float (x3 *. 60.) + 10)
           (int_of_float (y3 *. 60.) + 10);
    draw_string (Printf.sprintf "\\omega %.2f" robot#get_omega);
  
    synchronize ();
    Unix.sleepf 0.033;
    loop ()
    in let _ = loop () in Unix.close fd;