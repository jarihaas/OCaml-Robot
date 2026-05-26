open Graphics

let world_width  = 20.0   (* 12 - (-8) *)
let world_height = 16.0   (* 14 - (-2) *)
let scale        = 40.0


let world_to_screen (x, y) =
  let sx = (x +. 8.0) *. scale in
  let sy = (y +. 2.0) *. scale in
  (int_of_float sx, int_of_float sy)

let deg2rad d = d *. Float.pi /. 180.0

let draw_polygon points color =
  set_color color;
  let screen_pts = Array.of_list (List.map world_to_screen points) in
  fill_poly screen_pts

let rectangle_between (x1, y1) (x2, y2) width =
  let dx = x2 -. x1 in
  let dy = y2 -. y1 in
  let length = sqrt (dx *. dx +. dy *. dy) in
  if length = 0. then
    [(0., 0.); (0., 0.); (0., 0.); (0., 0.)]
  else
    let ux = dx /. length in
    let uy = dy /. length in
    let px = -. uy *. (width /. 2.) in
    let py = ux *. (width /. 2.) in
    [
      (x1 +. px, y1 +. py);
      (x1 -. px, y1 -. py);
      (x2 -. px, y2 -. py);
      (x2 +. px, y2 +. py)
    ]