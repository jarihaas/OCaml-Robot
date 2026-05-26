open Graphics
open Utility
open Robot

let () =
  open_graph (Printf.sprintf " %dx%d" 1280 270);
  set_window_title "OCaml Robot";

  let robot = new robot_obj in
  let start_time = Unix.gettimeofday () in

  let rec loop () =
    clear_graph ();

    let t = Unix.gettimeofday () -. start_time in
    let (x1, y1) = robot#get_p1 in
    let (x2, y2) = robot#get_p2 in
    let (x3, y3) = robot#get_p3 in

    robot#draw_arm t;

    set_color black;

    moveto (int_of_float (x1 *. 20.0) + 10)
          (int_of_float (y1 *. 20.0) + 10);
    draw_string
      (Printf.sprintf "\\theta_1 %.2f" robot#get_theta1);

    moveto (int_of_float (x2 *. 40.0) + 10)
          (int_of_float (y2 *. 40.0) + 10);
    draw_string
      (Printf.sprintf "\\theta_2 %.2f" robot#get_theta2);

    moveto (int_of_float (x3 *. 60.0) + 10)
          (int_of_float (y3 *. 60.0) + 10);
    draw_string
      (Printf.sprintf "\\theta_3 %.2f" robot#get_theta3);

    synchronize ();
    Unix.sleepf 0.033;

    if key_pressed () then ignore (read_key ())
    else loop ()
  in

  loop ()