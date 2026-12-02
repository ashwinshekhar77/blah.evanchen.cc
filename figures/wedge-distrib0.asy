size(15cm);
usepackage("amsmath");
defaultpen(fontsize(11pt));
pair origin = (0,0);

pair v1 = (1.5,0.7);
pair v2 = (-0.8,0.6);
pair w = (1,0);

picture base;
picture west, east;

fill(west, origin--v1--(v1+w)--w--cycle, palecyan);
fill(west, shift(v1)*(origin--v2--(v2+w)--w--cycle), paleblue);
fill(east, origin--(v1+v2)--(v1+v2+w)--w--cycle, palegreen);

dot(base, "$\mathbf{0}$", origin, dir(225));
dot(base, "$\mathbf{v}_1$", v1, dir(45));
dot(base, "$\mathbf{v}_1 + \mathbf{v}_2$", v1+v2, dir(90));
dot(base, "$\mathbf{e}_1$", w, dir(315));
dot(base, v1+w);
dot(base, v1+v2+w);

draw(base, "$1$", origin--w, dir(-90), black, EndArrow,  Margins);
draw(base, v1--(v1+w), black, EndArrow, Margins);
draw(base, (v1+v2)--(v1+v2+w), black, EndArrow, Margins);

add(west, base);
add(east, base);

picture pic;
for (int flag=0; flag<=1; ++flag) {
  pic = flag == 0 ? west : east;
  pen bpen = blue + (flag == 0 ? solid : dashed);
  arrowbar barr = flag == 0 ? EndArrow : None;
  draw(pic, flag == 0 ? "$+\mathbf{v}_1$" : "", origin--v1, bpen, barr, Margins);
  draw(pic, flag == 0 ? "$+\mathbf{v}_2$" : "", v1--(v1+v2), bpen, barr, Margins);
  draw(pic, flag == 0 ? "$+\mathbf{v}_1$" : "", w--(v1+w), bpen, barr, Margins);
  draw(pic, flag == 0 ? "$+\mathbf{v}_2$" : "", (v1+w)--(v1+v2+w), bpen, barr, Margins);

  pen gpen = deepgreen + (flag == 0 ? dashed : solid);
  arrowbar garr = flag == 0 ? None : EndArrow;
  draw(pic, origin--(v1+v2), gpen, garr, Margins);
  draw(pic, w--(v1+v2+w), gpen, garr, Margins);
}

label(west, "$\boxed{\mathbf{v}_1 \wedge \mathbf{e}_1 + \mathbf{v}_2 \wedge \mathbf{e}_1}$", (1,-0.4));
label(east, "$\boxed{(\mathbf{v}_1 + \mathbf{v}_2) \wedge \mathbf{e}_1}$", (1,-0.4));

add(west);
add(shift(3,0)*east);
