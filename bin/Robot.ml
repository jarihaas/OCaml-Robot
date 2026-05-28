open Graphics
open Utility

class robot_obj =
  object (self)
    val mutable p0          = (0.0, 0.0)
    val mutable p1          = (0.0, 0.0)
    val mutable p2          = (0.0, 0.0)
    val mutable p3          = (0.0, 0.0)
    val mutable p4          = (0.0, 0.0)
    val mutable p5          = (0.0, 0.0)

    val mutable epsilon     = 0.0
    val mutable iota        = 0.0
    val mutable omega       = 0.0

    val mutable alpha       = 0.0
    val mutable beta        = 0.0

    val         l1          = 5.0 
    val         l2          = 5.0
    val         arm_thick   = 0.8
    val         grip_length = 1.5
    val         grip_thick  = 0.5

    val         arm_clr     = rgb 0xf2 0x8c 0x28
    val         base_clr    = rgb 0x22 0x22 0x22
    val         gripper_clr = rgb 0x11 0x11 0x11

    method move_arm t =

      (* Angulos *)
      epsilon <- Utility.deg2rad (60.0  +. 25.0 *. sin t);
      iota    <- Utility.deg2rad (-50.0 +. 35.0 *. sin (1.5 *. t));
      omega   <- Utility.deg2rad (-20.0 -. 20.0 *. sin (3.0 *. t));
      alpha   <- epsilon +. iota;
      beta    <- alpha +. omega;

    method draw_arm =
      clear_graph ();

      (* Pontos *)
      p0      <- (0.0, 1.5);
      p1      <- (fst p0 +. l1 *. cos epsilon,
                 snd p0 +. l1 *. sin epsilon );
      p2      <- (fst p1 +. l2 *. cos alpha,
                 snd p1 +. l2 *. sin alpha );
      p3      <- (fst p2 +. grip_length *. cos beta,
                  snd p2 +. grip_length *. sin beta );
      p4      <- (fst p3 +. grip_length *. cos beta,
                  snd p3 +. grip_length *. sin beta );
      p5      <- (fst p4 +. grip_length *. cos beta,
                  snd p4 +. grip_length *. sin beta );

      (* Render *)
      let motor_points =
        [ (-1.5, -1.5);
        ( 1.5, -1.5);
        ( 1.5,  1.5);
        (-1.5,  1.5) ]
      in draw_polygon motor_points base_clr;

      let upper_poly    = Utility.rectangle_between p0 p1 arm_thick  in
      let forearm_poly  = Utility.rectangle_between p1 p2 arm_thick  in
      let wrist_poly    = Utility.rectangle_between p2 p3 arm_thick  in
      let hand_poly     = Utility.rectangle_between p3 p4 arm_thick  in
      let gripper_poly  = Utility.rectangle_between p4 p5 grip_thick in

      draw_polygon upper_poly arm_clr;
      draw_polygon forearm_poly arm_clr;
      draw_polygon wrist_poly arm_clr;
      draw_polygon hand_poly gripper_clr;
      draw_polygon gripper_poly gripper_clr;
      
      synchronize ()

    method get_p0     = p0
    method get_p1     = p1
    method get_p2     = p2
    method get_p3     = p3
    method get_p4     = p4

    method get_epsilon = epsilon *. 100.
    method get_iota = iota *. 100.
    method get_omega = omega *. 100.
    method get_alpha  = alpha  *. 100.
    method get_beta   = beta   *. 100.
  end

    