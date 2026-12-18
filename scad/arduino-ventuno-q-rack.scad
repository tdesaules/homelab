// Chassis 1 emplacement pour deux VENTUNO Q, derive du tiroir alimentation, mm.
// X=largeur, Y=profondeur depuis la facade, Z=bas du tiroir. PLA, assemblage colle.
// Douze plots integres au fond, avant-trous M2.5 borgnes ; tester coupon avant vissage.
// Quatre supports SSD USB-C : deux avant-droite, deux arriere-gauche, USB-C vers le centre.
// Huit bossages supplementaires recoivent les entretoises M2.5, corps 20 / male 6 mm.
// Cartes a plat, connecteurs face a face : gauche avancee, droite tournee de 180° et reculee.
// Le jeu de 2 mm est mesure au chant du PCB, pas aux debords des composants.
// Passage de cables arrondi dans la moitie droite de facade, decale vers le centre.
// Arriere calcule depuis le ventilateur : jeu de 2 mm, profondeur totale nominale 240.75 mm.
// Imprimer : floor et side_panel (side=0/1, segment=0/1), front (side=0/1),
// floor_key et front_key (une chacune), joint_key (huit : quatre fond, quatre flancs).
// corner_key : 17 equerres (5 fond/facade, 8 fond/flancs, 4 facade/flancs). Total : 37 pieces.
// Mettre les pieces bord a bord, puis poser et coller les raccords dans les empreintes ouvertes.
// Fonds : empreintes dessus ; facade et flancs : empreintes sur la face interieure.
// Equerres encastrees dans les deux panneaux ; jeu de colle et course d'insertion reserves.
// Fond asymetrique : joint a X=82 mm ; facade jointe au centre, joints decales.
// Cinq equerres fond/facade : deux sur le fond gauche, trois sur le droit.
// Celle au centre de la facade relie les deux demi-facades.
// floor_key comporte une croix au croisement des quatre fonds, posee par le dessus.
// Facade et flancs : face interieure vers le haut a l'export ; empreintes ouvertes.
// Les rainures de guidage des flancs restent sur la face exterieure opposee.
// completed/exploded/installed sont des vues, pas des pieces a imprimer.
// installed : deux tiroirs equipes superposes, dans slot_index et slot_index+1.
use <sbc-rack-core.scad>

/* [Selection] */
part = "completed"; // [completed,exploded,installed,floor,side_panel,front,floor_key,front_key,joint_key,corner_key,coupon,key_coupon,corner_coupon]
side = 0; // [0:Gauche,1:Droite]
segment = 0; // [0:Avant,1:Arriere]

/* [Affichage] */
show_hardware = true;
show_boards = true; // references STEP en F5, exclues des exports des pieces
show_ssd = true; // enveloppes 98 x 24 x 6 ; entretoises visibles avec show_hardware

/* [Placement des cartes] */
board_edge_clearance = 2; // PCB / flanc et PCB gauche / facade, PCB droit / rebord arriere
board_cooled_height = 29; // hauteur mesuree depuis le dessous du PCB, dissipateur inclus

/* [Fixations des cartes M2.5] */
post_height = 5; // dessus du fond / dessous du PCB ; jeu de 0.4 mm sous les composants STEP
post_diameter = 6.4;
post_foot_diameter = 8;
post_foot_height = 0.6;
post_pilot = 2.3; // avant-trou PLA, coupon 2.2 / 2.3 / 2.4 ; pas un filetage imprime
post_thread_depth = 6; // engagement utile dans le PLA, hors epaisseur du PCB
thread_tip_clearance = 0.3;
post_lead = 0.4;

/* [Supports SSD USB-C M.2] */
ssd_length = 98;
ssd_width = 24;
ssd_thickness = 6;
ssd_hole_near = 22; // depuis le bord oppose a la prise USB-C, le long des 98 mm
ssd_hole_far = 52;
ssd_hole_diameter = 2.7; // passage M2.5 du gabarit, diametre reel a confirmer
ssd_edge_clearance = 2;
ssd_row_gap = 2;
ssd_board_clearance = 2; // paire rapprochee du chant du PCB Arduino
ssd_standoff_height = 20; // corps hors filetage
ssd_standoff_thread = 6; // filetage male engage dans le PLA
ssd_standoff_flats = 5; // encombrement de reference de l'entretoise hexagonale
ssd_bottom_skin = 1.2; // peau minimale sous les avant-trous borgnes

/* [Tiroir] */
slot_index = 0;
fan_clearance = 2; // distance entre l'arriere du tiroir et le ventilateur
floor_thickness = 3;
rear_lip_height = 8;
front_edge_clearance = 0.2;
join_fit = 0.15; // jeu des logements par face ; coupes espacees de cette valeur
key_inset = 0.5; // [0:0.05:1] Retrait par bord des cles plates seules, en mm
floor_join_x = 82; // joint gauche/droite du fond, decale de celui de la facade
floor_cross_span = 40; // envergure transversale de la croix integree a floor_key
floor_cross_width = 8; // largeur des bras avant/arriere au croisement des quatre fonds

/* [Equerres a coller] */
corner_width = 10; // largeur de collage, egalement hauteur d'impression de la piece sur chant
corner_length = 8; // longueur du pied encastre dans le fond
corner_height = 5.7; // hauteur depuis le bas du pied ; sommet nominal Z=7.5

/* [Passage de cables en facade] */
front_cable_width = 35; // dimensions utiles cote interieur : passage initial elargi de 5 mm par cote
front_cable_height = 30;
front_cable_radius = 3;
front_cable_offset = -5; // decalage du centre en X : negatif vers la gauche
port_chamfer_depth = 3; // depuis la face exterieure, reste 1 mm droit au nominal
port_chamfer_width = 1; // evasement par bord

/* [Ventilation] */
vent_hex_flat = 5;
vent_web = 2;
vent_border = 6;
vent_joint_margin = 2;
vent_support_margin = 2; // matiere pleine autour des pieds des plots

/* [Vis de facade] */
head_diameter = 8;
head_depth = 2.5;
peg_fit = 0.3;

/* [Hidden] */
$fn = $preview ? 24 : 48;
vq_e = 0.02;
vq_w = rack_value("chassis_width");
vq_wall = rack_value("chassis_wall_thickness");
vq_front = rack_value("front_thickness");
vq_h = slot_height(slot_index);
vq_mount_z = slot_mount_z(slot_index)-slot_z(slot_index);
vq_groove_h = rack_value("rail_height")+2*rack_value("rail_fit");
vq_groove_z = vq_mount_z-vq_groove_h/2;
vq_groove_d = rack_value("rail_groove_depth");
vq_rear = rack_value("fan_front")-fan_clearance;
vq_lip_y = vq_rear-vq_wall;
vq_body_front = vq_front+join_fit;
vq_split_y = (vq_body_front+vq_lip_y)/2;
vq_split_x = vq_w/2;
vq_ear = rack_value("ear_width")-front_edge_clearance;
vq_key_t = 1.2;
vq_key_start = 20;
vq_key_length = vq_lip_y-vq_key_start-14;
vq_front_key_z = floor_thickness-vq_key_t+corner_height+2;
vq_front_key_h = vq_h-vq_front_key_z-4;
vq_side_key_z = [floor_thickness+6,vq_h-9];
// Deux raccords espaces par cote, repartis entre le flanc et les bras de la croix.
vq_floor_key_x = concat(
    [for(t=[.25,.75]) vq_wall+t*(floor_join_x-floor_cross_span/2-vq_wall)],
    [for(t=[.25,.75]) floor_join_x+floor_cross_span/2
        +t*(vq_w-vq_wall-floor_join_x-floor_cross_span/2)]);
vq_front_brace_x = [floor_join_x/3+post_foot_diameter/2,2*floor_join_x/3,
                   vq_w/2,(vq_w/2+vq_w-vq_wall)/2,vq_w-vq_wall-corner_width-corner_length];
vq_side_brace_y = [for(t=[.125,.375,.625,.875]) vq_body_front+t*(vq_lip_y-vq_body_front)];
vq_front_corner_z = [floor_thickness+3,vq_h-corner_width-5];
vq_corner_slide = vq_key_t+join_fit;
vq_corner_top = floor_thickness-vq_key_t+corner_height;

function ventuno_slot_index() = slot_index;
function ventuno_slots() = [slot_index,slot_index+1];
function vq_key_size(kind) = kind=="floor" ? [6,vq_key_length]
    : kind=="front" ? [8,vq_front_key_h]
    : assert(kind=="joint","Cle inconnue") [6,30];
function vq_mount_xs() = [-rack_value("ear_width")/2,vq_w+rack_value("ear_width")/2];
function vq_cable_origin() = [3*vq_w/4+front_cable_offset-front_cable_width/2,(vq_h-front_cable_height)/2];

// Source : sbc/arduino-ventuno-q/ABX00181-step/VENTUNOQ.step, sans refroidissement.
// PCB 100 x 160 ; dessus Z=0. Repere STEP conserve par export-ventuno-step.py.
function vq_pcb_size() = [100,160,1.9971004];
function vq_step_bounds() = [[0,-.350982361,-6.5971],[102.348052732,160,16.400001495]];
// Six perçages de fixation Ø3.2 extraits du PCB STEP, hors fixations du radiateur.
function vq_pcb_holes() = [[14.117,6.6],[92,4],[3.5,156],[90,156],[3.5,59],[61.5,59]];
function vq_board_origin(which) =
    [which==0?vq_wall+board_edge_clearance:vq_w-vq_wall-board_edge_clearance,
     which==0?vq_front+board_edge_clearance:vq_lip_y-board_edge_clearance,
     floor_thickness+post_height+vq_pcb_size()[2]];
function vq_board_point(which,p) = let(o=vq_board_origin(which),s=which==0?1:-1)
    o+[s*p[0],s*p[1],p[2]];
// Memes transformations pour le modele et ses fixations ; Z=surface d'appui PCB.
function vq_mount_points(which) = [for(p=vq_pcb_holes())
    vq_board_point(which,[p[0],p[1],-vq_pcb_size()[2]])];
function vq_post_height() = post_height;
function vq_post_depth() = post_thread_depth+thread_tip_clearance;
function vq_cooled_top_z() = floor_thickness+post_height+board_cooled_height;
function vq_board_bounds(which) = let(b=vq_step_bounds(),
    a=vq_board_point(which,b[0]),c=vq_board_point(which,b[1]))
    [[min(a[0],c[0]),min(a[1],c[1]),a[2]],
     [max(a[0],c[0]),max(a[1],c[1]),c[2]]];
module vq_boards_validate() {
    assert(board_edge_clearance>=2 && post_height>0);
    assert(board_cooled_height>=vq_pcb_size()[2]+vq_step_bounds()[1][2]);
    assert(vq_cooled_top_z()<vq_h,"Carte avec dissipateur trop haute pour cet emplacement");
    assert(vq_board_origin(1)[1]-vq_pcb_size()[1]>vq_board_origin(0)[1],
           "La carte droite doit rester decalee vers l'arriere");
    for(which=[0,1]) {
        b=vq_board_bounds(which);
        assert(b[0][0]>vq_wall && b[1][0]<vq_w-vq_wall,"Carte trop proche d'un flanc");
        assert(b[0][1]>vq_front && b[1][1]<vq_lip_y,"Carte trop proche de la facade ou du rebord");
        assert(b[0][2]>=floor_thickness+.4-.00001,"Conserver 0.4 mm sous les composants STEP");
        assert(b[1][2]<vq_h,"Carte trop haute pour cet emplacement");
    }
    assert(vq_board_bounds(0)[1][0]<vq_board_bounds(1)[0][0],"Collision entre les cartes");
    assert(post_pilot>0 && post_pilot<2.5 && post_diameter>=post_pilot+2*post_lead+2);
    assert(post_foot_diameter>=post_diameter && post_foot_height>0 && post_foot_height<vq_post_height());
    assert(post_thread_depth>0 && thread_tip_clearance>=.3);
    assert(post_lead>0 && post_lead<vq_post_depth());
    assert(floor_thickness+vq_post_height()-vq_post_depth()>=1.2,
           "Conserver au moins 1.2 mm sous les avant-trous borgnes");
    assert(vent_support_margin>=2);
    for(which=[0,1],p=vq_mount_points(which)) {
        r=post_foot_diameter/2;
        assert(p[0]-r>vq_wall && p[0]+r<vq_w-vq_wall,"Plot trop proche d'un flanc");
        assert(p[1]-r>vq_body_front && p[1]+r<vq_lip_y,"Plot trop proche de la facade ou du rebord");
        assert(abs(p[0]-floor_join_x)>r+3+join_fit,"Plot sur la cle longitudinale du fond");
        assert(abs(p[1]-vq_split_y)>r+15+join_fit,"Plot sur la jonction avant/arriere");
    }
    children();
}
module vq_board_position(which) {
    assert(which==0 || which==1);
    translate(vq_board_origin(which)) rotate([0,0,which==0?0:180]) children();
}
module vq_board_model(which) {
    vq_board_position(which) import("arduino-ventuno-q-step.3mf",convexity=10);
}
module vq_board_references() {
    vq_boards_validate() for(which=[0,1]) %color(which==0?"#50764b":"#b78c4e") vq_board_model(which);
}

// Sommet des supports aligne sur la hauteur mesuree de la carte avec dissipateur.
function vq_ssd_seat_z() = vq_cooled_top_z()-ssd_standoff_height-ssd_thickness;
function vq_ssd_post_height() = vq_ssd_seat_z()-floor_thickness;
// group=0 : arriere-gauche ; group=1 : avant-droite. row=0/1, de l'avant vers l'arriere.
function vq_ssd_y(group,row) = group==0
    ? vq_board_origin(0)[1]+vq_pcb_size()[1]+ssd_board_clearance+row*(ssd_width+ssd_row_gap)
    : vq_board_origin(1)[1]-vq_pcb_size()[1]-ssd_board_clearance-2*ssd_width-ssd_row_gap
        +row*(ssd_width+ssd_row_gap);
// Origine au coin du bord oppose a l'USB-C ; rotation de 180° pour le groupe droit.
function vq_ssd_origin(group,row) = [group==0?vq_wall+ssd_edge_clearance:vq_w-vq_wall-ssd_edge_clearance,
    vq_ssd_y(group,row)+(group==0?0:ssd_width),vq_ssd_seat_z()+ssd_standoff_height];
function vq_ssd_bounds(group,row) = let(o=vq_ssd_origin(group,row),
    low=o-(group==0?[0,0,0]:[ssd_length,ssd_width,0]))
    [low,low+[ssd_length,ssd_width,ssd_thickness]];
function vq_ssd_mount_points(group=undef,row=undef) =
    [for(g=is_undef(group)?[0,1]:[group],r=is_undef(row)?[0,1]:[row],h=[ssd_hole_near,ssd_hole_far])
        let(o=vq_ssd_origin(g,r),s=g==0?1:-1)
        [o[0]+s*h,o[1]+s*ssd_width/2,vq_ssd_seat_z()]];
function vq_boxes_clear(a,b,gap) = len([for(i=[0:2])
    if(a[1][i]+gap<=b[0][i] || b[1][i]+gap<=a[0][i]) i])>0;
module vq_ssd_validate() {
    assert(ssd_length>0 && ssd_width>0 && ssd_thickness>0);
    assert(ssd_edge_clearance>=2 && ssd_row_gap>=2 && ssd_bottom_skin>=1.2);
    assert(ssd_board_clearance>=2);
    assert(ssd_standoff_height>0 && ssd_standoff_thread>0);
    assert(ssd_standoff_flats>=2.5 && ssd_standoff_flats/cos(30)<=post_diameter);
    assert(ssd_hole_diameter>2.5 && ssd_hole_diameter<ssd_width);
    assert(ssd_hole_near>post_foot_diameter/2 && ssd_hole_far>ssd_hole_near+post_foot_diameter);
    assert(ssd_hole_far+post_foot_diameter/2<ssd_length);
    assert(post_foot_height<=vq_ssd_post_height() && post_lead<ssd_standoff_thread);
    assert(vq_ssd_seat_z()-ssd_standoff_thread-thread_tip_clearance>=ssd_bottom_skin,
           "Bossages SSD trop bas pour le filetage male de 6 mm et la peau de fond");
    for(g=[0,1],r=[0,1]) {
        b=vq_ssd_bounds(g,r);
        assert(b[0][0]>=vq_wall+ssd_edge_clearance && b[1][0]<=vq_w-vq_wall-ssd_edge_clearance);
        assert(b[0][1]>=vq_front+ssd_edge_clearance && b[1][1]<=vq_lip_y-ssd_edge_clearance);
        assert(b[1][2]<vq_h-1,"Support SSD trop haut");
        for(which=[0,1]) assert(vq_boxes_clear(b,vq_board_bounds(which),2),"SSD trop proche d'une VENTUNO");
    }
    for(p=vq_ssd_mount_points()) {
        r=post_foot_diameter/2;
        assert(p[0]-r>vq_wall && p[0]+r<vq_w-vq_wall);
        assert(p[1]-r>vq_body_front && p[1]+r<vq_lip_y);
        assert(abs(p[0]-floor_join_x)>r+3+join_fit,"Bossage SSD sur la cle longitudinale du fond");
        assert(abs(p[1]-vq_split_y)>r+15+join_fit,"Bossage SSD sur la jonction avant/arriere");
        for(which=[0,1],q=vq_mount_points(which))
            assert(norm([p[0]-q[0],p[1]-q[1]])>post_foot_diameter+2,"Bossages SSD/VENTUNO trop proches");
    }
    children();
}
module vq_ssd_model(group,row) {
    translate(vq_ssd_origin(group,row)) rotate([0,0,group==0?0:180]) difference() {
        cube([ssd_length,ssd_width,ssd_thickness]);
        for(h=[ssd_hole_near,ssd_hole_far]) translate([h,ssd_width/2,-vq_e])
            cylinder(d=ssd_hole_diameter,h=ssd_thickness+2*vq_e);
    }
}
module vq_ssd_standoffs(threads=true) {
    for(p=vq_ssd_mount_points()) translate(p) {
        difference() {
            cylinder(d=ssd_standoff_flats/cos(30),h=ssd_standoff_height,$fn=6);
            translate([0,0,ssd_standoff_height-min(5,ssd_standoff_height)])
                cylinder(d=2.1,h=min(5,ssd_standoff_height)+vq_e);
        }
        if(threads) translate([0,0,-ssd_standoff_thread]) cylinder(d=2.5,h=ssd_standoff_thread);
    }
}
module vq_ssd_references(hardware=true) {
    for(g=[0,1],r=[0,1]) %color("#596d83") vq_ssd_model(g,r);
    if(hardware) %color("#c9aa68") vq_ssd_standoffs();
}

module vq_validate() {
    assert(slot_index>=0 && slot_index<rack_value("units") && floor(slot_index)==slot_index);
    assert(fan_clearance>=2,"Conserver au moins 2 mm devant le ventilateur");
    assert(vq_rear>vq_body_front+120 && vq_w>2*vq_wall);
    assert(vq_wall>=3 && vq_groove_d<vq_wall);
    assert(join_fit>0 && join_fit<vq_key_t);
    assert(min(floor_thickness,vq_front,vq_wall)-vq_key_t-join_fit>=1.2,
           "Garder 1.2 mm sous les empreintes ouvertes");
    assert(rear_lip_height>floor_thickness && rear_lip_height<vq_groove_z);
    assert(head_depth>0 && head_depth<vq_front && head_diameter>rack_value("screw_clearance"));
    assert(vent_hex_flat>0 && vent_web>=2 && vent_border>=6 && vent_joint_margin>=2);
    assert(vq_key_length>30 && vq_key_length<=220);
    assert(vq_front_key_h>6 && vq_front_key_h+2*join_fit<vq_h);
    assert(corner_width>=8 && corner_length>vq_key_t && corner_height>vq_key_t);
    assert(vq_body_front+vq_key_t<vq_board_bounds(0)[0][1],"Equerre devant la carte trop epaisse");
    assert(vq_wall+join_fit+vq_key_t<vq_board_bounds(0)[0][0],"Equerre laterale trop epaisse");
    assert(vq_front_key_z-join_fit>0 && vq_front_key_z+vq_front_key_h+join_fit<vq_h);
    assert(corner_width/2+join_fit+vq_wall<vq_front_brace_x[0]
           && vq_front_brace_x[len(vq_front_brace_x)-1]+corner_width/2+join_fit<vq_w-vq_wall);
    assert(vq_front_brace_x[0]-corner_width/2-join_fit
           >vq_wall-vq_key_t+corner_length+vq_corner_slide+join_fit+1.2);
    assert(vq_front_brace_x[len(vq_front_brace_x)-1]+corner_width/2+join_fit
           <vq_w-vq_wall+vq_key_t-corner_length-vq_corner_slide-join_fit-1.2,
           "Les empreintes fond/facade doivent eviter les equerres des angles lateraux");
    assert(floor_join_x>vq_wall+6 && floor_join_x<vq_w-vq_wall-6);
    for(x=vq_front_brace_x)
        assert(abs(x-floor_join_x)>corner_width/2+join_fit,
               "La coupe du fond doit eviter les empreintes d'equerres");
    for(y=vq_side_brace_y) assert(abs(y-vq_split_y)>corner_width/2+15+join_fit);
    for(z=vq_front_corner_z) assert(z-join_fit>floor_thickness+join_fit && z+corner_width+join_fit<vq_h);
    assert(vq_front_corner_z[0]+corner_width+join_fit<vq_groove_z
           && vq_front_corner_z[1]-join_fit>vq_groove_z+vq_groove_h,
           "Les empreintes d'angle doivent eviter les rainures de guidage exterieures");
    assert(vq_front_key_z-join_fit>vq_corner_top+join_fit+1.2);
    assert(vq_front_corner_z[1]-vq_front_corner_z[0]>corner_width);
    assert(floor_cross_span>floor_cross_width && floor_cross_width>=6 && floor_cross_span<=220);
    assert(floor_join_x-floor_cross_span/2-join_fit>vq_wall
           && floor_join_x+floor_cross_span/2+join_fit<vq_w-vq_wall);
    assert(vq_split_y-floor_cross_width/2>vq_key_start
           && vq_split_y+floor_cross_width/2<vq_key_start+vq_key_length);
    for(x=vq_floor_key_x) assert(abs(x-floor_join_x)>floor_cross_span/2+3+2*join_fit+vent_joint_margin,
        "Les cles avant/arriere doivent eviter la croix centrale");
    for(x=vq_floor_key_x) assert(x-3-join_fit>vq_wall && x+3+join_fit<vq_w-vq_wall,
        "Les raccords du fond doivent eviter les logements des flancs");
    for(i=[0,2]) assert(vq_floor_key_x[i+1]-vq_floor_key_x[i]>6+2*join_fit+2*vent_joint_margin,
        "Garder de la matiere entre les deux raccords de chaque cote");
    assert(vq_split_y-15-join_fit>vq_body_front && vq_split_y+15+join_fit<vq_lip_y);
    assert(vq_side_key_z[0]-3-join_fit>floor_thickness+join_fit);
    assert(vq_side_key_z[0]+3+join_fit<vq_groove_z);
    assert(vq_side_key_z[1]-3-join_fit>vq_groove_z+vq_groove_h);
    assert(vq_side_key_z[1]+3+join_fit<vq_h);
    // Bornes conservatrices des pieces posees a plat sur un plateau 220 x 220.
    assert(vq_split_x+vq_ear+vq_front/2<=220 && vq_h<=220);
    assert(max(floor_join_x,vq_w-floor_join_x)+floor_thickness/2<=220);
    assert(max(vq_split_y-vq_front+2,vq_rear-vq_split_y)<=220);
    assert(front_cable_width>0 && front_cable_height>0 && front_cable_radius>0);
    assert(2*front_cable_radius<min(front_cable_width,front_cable_height));
    assert(port_chamfer_depth>=0 && port_chamfer_depth<vq_front && port_chamfer_width>=0);
    assert(vq_cable_origin()[0]-port_chamfer_width>vq_split_x+4+join_fit+1,
           "Le passage doit eviter la cle de facade");
    assert(vq_cable_origin()[0]+front_cable_width+port_chamfer_width<vq_w-vq_wall-join_fit-1,
           "Le passage doit eviter le flanc droit");
    assert(vq_cable_origin()[1]>vq_corner_top+1
           && vq_cable_origin()[1]+front_cable_height+port_chamfer_width<vq_h-1,
            "Garder de la matiere autour du passage et au-dessus des equerres");
    vq_boards_validate() vq_ssd_validate() children();
}

module vq_key_outline(kind,clearance=0,inset=0) {
    size=vq_key_size(kind);
    // Garder le rayon de 0.5 mm et les centres des bras de la croix.
    margin=.5+inset;
    trim=[2*margin,2*margin];
    offset(delta=clearance) union() {
        translate([margin,margin]) offset(r=.5) square(size-trim);
        if(kind=="floor")
            translate([3-floor_cross_span/2+margin,vq_split_y-vq_key_start-floor_cross_width/2+margin])
                offset(r=.5) square([floor_cross_span,floor_cross_width]-trim);
    }
}
module vq_key(kind,clearance=0) {
    linear_extrude(vq_key_t+2*clearance)
        vq_key_outline(kind,clearance,clearance==0 ? key_inset : 0);
}
module vq_floor_long_key(clearance=0) {
    translate([floor_join_x-3,vq_key_start,floor_thickness-vq_key_t-clearance])
        vq_key("floor",clearance);
}
module vq_front_key(clearance=0) {
    translate([vq_split_x-4,vq_front+clearance,vq_front_key_z])
        rotate([90,0,0]) vq_key("front",clearance);
}
module vq_floor_joint_key(x,clearance=0) {
    translate([x-3,vq_split_y-15,floor_thickness-vq_key_t-clearance])
        vq_key("joint",clearance);
}
module vq_side_joint_key(which,z,clearance=0) {
    x=(which==0?vq_wall-vq_key_t:vq_w-vq_wall)-clearance;
    multmatrix([[0,0,1,x],[0,1,0,vq_split_y-15],[1,0,0,z-3],[0,0,0,1]])
        vq_key("joint",clearance);
}

// Une seule equerre pour les trois types d'angles, imprimee sur chant sans surplomb.
module vq_corner_profile() {
    union() {
        square([corner_length,vq_key_t]);
        square([vq_key_t,corner_height]);
    }
}
module vq_corner_key() { linear_extrude(corner_width) vq_corner_profile(); }
module vq_front_floor_brace(x) {
    multmatrix([[0,0,1,x-corner_width/2],[1,0,0,vq_front-vq_key_t],
                [0,1,0,floor_thickness-vq_key_t],[0,0,0,1]]) vq_corner_key();
}
module vq_side_floor_brace(which,y) {
    x=which==0?vq_wall-vq_key_t:vq_w-vq_wall+vq_key_t;
    multmatrix([[which==0?1:-1,0,0,x],[0,0,1,y-corner_width/2],
                [0,1,0,floor_thickness-vq_key_t],[0,0,0,1]]) vq_corner_key();
}
module vq_front_side_brace(which,z) {
    translate([which==0?vq_wall-vq_key_t:vq_w-vq_wall+vq_key_t,vq_front-vq_key_t,z])
        scale([which==0?1:-1,1,1]) vq_corner_key();
}
module vq_corner_floor_outline() {
    for(x=vq_front_brace_x) translate([x-corner_width/2,vq_front-vq_key_t])
        square([corner_width,corner_length+vq_corner_slide]);
    for(which=[0,1],y=vq_side_brace_y)
        translate([which==0?vq_wall-vq_key_t:vq_w-vq_wall+vq_key_t-corner_length-vq_corner_slide,y-corner_width/2])
            square([corner_length+vq_corner_slide,corner_width]);
}
module vq_corner_floor_pockets() {
    translate([0,0,floor_thickness-vq_key_t-join_fit])
        linear_extrude(vq_key_t+join_fit+vq_e)
            offset(delta=join_fit) vq_corner_floor_outline();
}
// Profils des empreintes de parois : X/Z pour la facade, Y/Z pour les flancs.
module vq_corner_front_outline() {
    for(x=vq_front_brace_x) translate([x-corner_width/2,floor_thickness-vq_key_t])
        square([corner_width,corner_height]);
    // Le surplus en longueur permet d'engager la facade puis de glisser vers le flanc.
    for(which=[0,1],z=vq_front_corner_z)
        translate([which==0?vq_wall-vq_key_t:vq_w-vq_wall+vq_key_t-corner_length-vq_corner_slide,z])
            square([corner_length+vq_corner_slide,corner_width]);
}
module vq_corner_side_outline() {
    for(y=vq_side_brace_y) translate([y-corner_width/2,floor_thickness-vq_key_t])
        square([corner_width,corner_height]);
    for(z=vq_front_corner_z) translate([vq_front-vq_key_t,z]) square([corner_height,corner_width]);
}
module vq_corner_front_pockets() {
    multmatrix([[1,0,0,0],[0,0,1,vq_front-vq_key_t-join_fit],[0,1,0,0],[0,0,0,1]])
        linear_extrude(vq_key_t+join_fit+vq_e) offset(delta=join_fit) vq_corner_front_outline();
}
module vq_corner_side_pockets(which) {
    x=which==0?vq_wall-vq_key_t-join_fit:vq_w-vq_wall-vq_e;
    multmatrix([[0,0,1,x],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
        linear_extrude(vq_key_t+join_fit+vq_e) offset(delta=join_fit) vq_corner_side_outline();
}
module vq_corner_braces(explode=0) {
    for(x=vq_front_brace_x)
        translate([x<floor_join_x?-explode:explode,0,explode]) vq_front_floor_brace(x);
    for(which=[0,1],y=vq_side_brace_y)
        translate([(2*which-1)*1.5*explode,y>vq_split_y?explode:0,explode]) vq_side_floor_brace(which,y);
    for(which=[0,1],z=vq_front_corner_z)
        translate([(2*which-1)*1.5*explode,-explode,0]) vq_front_side_brace(which,z);
}

module vq_honeycomb(w,h) {
    pitch=vent_hex_flat+vent_web;
    radius=pitch/sqrt(3);
    for(i=[-1:ceil(w/(1.5*radius))+1],j=[-1:ceil(h/pitch)+1])
        translate([i*1.5*radius,(j+(i%2)/2)*pitch]) circle(r=vent_hex_flat/sqrt(3),$fn=6);
}
module vq_floor_vents() {
    difference() {
        intersection() {
            translate([vq_wall+vent_border,vq_body_front+vent_border])
                square([vq_w-2*(vq_wall+vent_border),vq_lip_y-vq_body_front-2*vent_border]);
            vq_honeycomb(vq_w,vq_rear);
        }
        translate([floor_join_x-3-join_fit-vent_joint_margin,0])
            square([6+2*(join_fit+vent_joint_margin),vq_rear]);
        // Proteger les peaux du logement de la croix contre les hexagones.
        translate([floor_join_x-3,vq_key_start])
            offset(delta=vent_joint_margin) vq_key_outline("floor",join_fit);
        translate([0,vq_split_y-vent_joint_margin-join_fit])
            square([vq_w,2*(vent_joint_margin+join_fit)]);
        for(x=vq_floor_key_x) translate([x-3,vq_split_y-15])
            offset(delta=vent_joint_margin) vq_key_outline("joint",join_fit);
        for(which=[0,1],p=vq_mount_points(which)) translate([p[0],p[1]])
            circle(d=post_foot_diameter+2*vent_support_margin);
        for(p=vq_ssd_mount_points()) translate([p[0],p[1]])
            circle(d=post_foot_diameter+2*vent_support_margin);
        offset(delta=join_fit+vent_joint_margin) vq_corner_floor_outline();
    }
}
module vq_side_vents() {
    difference() {
        intersection() {
            translate([vq_body_front+max(vent_border,corner_height+vent_joint_margin),
                       max(vent_border,vq_corner_top+vent_joint_margin)])
                square([vq_lip_y-vq_body_front-vent_border-max(vent_border,corner_height+vent_joint_margin),
                        vq_h-vent_border-max(vent_border,vq_corner_top+vent_joint_margin)]);
            vq_honeycomb(vq_rear,vq_h);
        }
        translate([0,vq_groove_z-vent_joint_margin])
            square([vq_rear,vq_groove_h+2*vent_joint_margin]);
        // Bande pleine portant les deux cles de jonction avant/arriere.
        translate([vq_split_y-15-join_fit-vent_joint_margin,0])
            square([30+2*(join_fit+vent_joint_margin),vq_h]);
        offset(delta=join_fit+vent_joint_margin) vq_corner_side_outline();
    }
}

module vq_post_solid() {
    cylinder(d=post_diameter,h=vq_post_height());
    cylinder(d1=post_foot_diameter,d2=post_diameter,h=post_foot_height);
}
module vq_post_bore(pilot=post_pilot) {
    translate([0,0,vq_post_height()-vq_post_depth()]) cylinder(d=pilot,h=vq_post_depth()+vq_e);
    translate([0,0,vq_post_height()-post_lead]) cylinder(d1=pilot,d2=pilot+.4,h=post_lead+vq_e);
}
module vq_ssd_post_solid() {
    cylinder(d=post_diameter,h=vq_ssd_post_height());
    cylinder(d1=post_foot_diameter,d2=post_diameter,h=post_foot_height);
}
module vq_ssd_post_bore(pilot=post_pilot) {
    depth=ssd_standoff_thread+thread_tip_clearance;
    translate([0,0,vq_ssd_post_height()-depth]) cylinder(d=pilot,h=depth+vq_e);
    translate([0,0,vq_ssd_post_height()-post_lead])
        cylinder(d1=pilot,d2=pilot+.4,h=post_lead+vq_e);
}
module vq_floor() {
    difference() {
        union() {
            translate([0,vq_body_front,0]) cube([vq_w,vq_lip_y-vq_body_front,floor_thickness]);
            translate([0,vq_lip_y,0]) cube([vq_w,vq_wall,rear_lip_height]);
            for(which=[0,1],p=vq_mount_points(which))
                translate([p[0],p[1],floor_thickness]) vq_post_solid();
            for(p=vq_ssd_mount_points()) translate([p[0],p[1],floor_thickness]) vq_ssd_post_solid();
        }
        vq_corner_floor_pockets();
        vq_floor_long_key(join_fit);
        for(x=vq_floor_key_x) vq_floor_joint_key(x,join_fit);
        for(which=[0,1],p=vq_mount_points(which))
            translate([p[0],p[1],floor_thickness]) vq_post_bore();
        for(p=vq_ssd_mount_points()) translate([p[0],p[1],floor_thickness]) vq_ssd_post_bore();
        translate([0,0,-vq_e]) linear_extrude(floor_thickness+2*vq_e) vq_floor_vents();
    }
}
module vq_side(which) {
    difference() {
        translate([which==0?0:vq_w-vq_wall,vq_body_front,floor_thickness+join_fit])
            cube([vq_wall,vq_lip_y-join_fit-vq_body_front,vq_h-floor_thickness-join_fit]);
        translate([which==0?-vq_e:vq_w-vq_groove_d,vq_body_front-vq_e,vq_groove_z])
            cube([vq_groove_d+vq_e,vq_lip_y-vq_body_front+2*vq_e,vq_groove_h]);
        for(z=vq_side_key_z) vq_side_joint_key(which,z,join_fit);
        vq_corner_side_pockets(which);
        multmatrix([[0,0,1,which==0?-vq_e:vq_w-vq_wall-vq_e],
                    [1,0,0,0],[0,1,0,0],[0,0,0,1]])
            linear_extrude(vq_wall+2*vq_e) vq_side_vents();
    }
}
module vq_cable_outline() {
    translate(vq_cable_origin()+[front_cable_radius,front_cable_radius])
        offset(r=front_cable_radius)
            square([front_cable_width-2*front_cable_radius,front_cable_height-2*front_cable_radius]);
}
module vq_cable_opening() {
    drawer_front_opening(vq_front,port_chamfer_depth,port_chamfer_width) vq_cable_outline();
}
module vq_front_vents() {
    difference() {
        intersection() {
            // Cadre plein : oreilles, surfaces de collage des equerres et chants proteges.
            translate([vq_wall+max(vent_border,join_fit+corner_length+vent_joint_margin),
                       max(vent_border,vq_corner_top+vent_joint_margin)])
                square([vq_w-2*(vq_wall+max(vent_border,join_fit+corner_length+vent_joint_margin)),
                        vq_h-vent_border-max(vent_border,vq_corner_top+vent_joint_margin)]);
            vq_honeycomb(vq_w,vq_h);
        }
        translate([vq_split_x-4-join_fit-vent_joint_margin,0])
            square([8+2*(join_fit+vent_joint_margin),vq_h]);
        // Inclure l'evasement exterieur pour garder une nervure pleine autour du passage.
        offset(delta=port_chamfer_width+vent_web) vq_cable_outline();
        offset(delta=join_fit+vent_joint_margin) vq_corner_front_outline();
    }
}
module vq_front_panel() {
    difference() {
        translate([-vq_ear,0,0]) cube([vq_w+2*vq_ear,vq_front,vq_h]);
        vq_cable_opening();
        multmatrix([[1,0,0,0],[0,0,1,-vq_e],[0,1,0,0],[0,0,0,1]])
            linear_extrude(vq_front+2*vq_e) vq_front_vents();
        for(x=vq_mount_xs()) {
            translate([x,0,vq_mount_z]) rotate([-90,0,0])
                drawer_mount_bore(vq_front,head_diameter,head_depth);
            for(sign=[-1,1])
                translate([x,vq_front-rack_value("peg_height")-.2,vq_mount_z+sign*rack_value("peg_offset")])
                    rotate([-90,0,0]) cylinder(d=rack_value("peg_diameter")+peg_fit,
                                               h=rack_value("peg_height")+.2+vq_e);
        }
        vq_front_key(join_fit);
        vq_corner_front_pockets();
    }
}

// Coupe droite selon X : chants verticaux, jeu de collage total join_fit.
module vq_split_profile(which,at=vq_split_x) {
    reach=vq_w+2*vq_ear+10;
    if(which==0)
        translate([-reach,-vq_e]) square([reach+at-join_fit/2,2*vq_h+vq_e]);
    else
        translate([at+join_fit/2,-vq_e]) square([reach-at-join_fit/2,2*vq_h+vq_e]);
}
module vq_depth_piece(piece) {
    intersection() {
        children();
        translate([-vq_ear-1,piece==0?-1:vq_split_y+join_fit/2,-1])
            cube([vq_w+2*vq_ear+2,piece==0?vq_split_y+1-join_fit/2:vq_rear-vq_split_y+1,vq_h+2]);
    }
}
module vq_floor_piece(which,piece) {
    vq_depth_piece(piece) intersection() {
        vq_floor();
        multmatrix([[1,0,0,0],[0,0,1,-vq_e],[0,1,0,0],[0,0,0,1]])
            linear_extrude(vq_rear+2*vq_e) vq_split_profile(which,floor_join_x);
    }
}
module vq_front_piece(which) {
    intersection() {
        vq_front_panel();
        translate([0,0,-vq_e]) linear_extrude(vq_h+2*vq_e) vq_split_profile(which);
    }
}
module ventuno_tray(explode=0) {
    for(which=[0,1]) {
        for(piece=[0,1]) translate([(2*which-1)*explode,piece*explode,0]) {
            color("#84aaa1") vq_floor_piece(which,piece);
            color("#7199ac") translate([(2*which-1)*explode,0,explode])
                vq_depth_piece(piece) vq_side(which);
        }
        color("#416886") translate([(2*which-1)*explode,-explode,0]) vq_front_piece(which);
    }
    color("#d0aa65") {
        vq_corner_braces(explode);
        vq_floor_long_key();
        translate([0,-explode,0]) vq_front_key();
        for(x=vq_floor_key_x) vq_floor_joint_key(x);
        for(which=[0,1],z=vq_side_key_z)
            translate([(2*which-1)*2*explode,0,explode]) vq_side_joint_key(which,z);
    }
}
module ventuno_install(at=slot_index) {
    assert(at>=0 && at<rack_value("units") && floor(at)==at,"Emplacement VENTUNO invalide");
    assert(abs(slot_height(at)-vq_h)<.00001
           && abs(slot_mount_z(at)-slot_z(at)-vq_mount_z)<.00001,
           "Le second emplacement doit avoir les memes interfaces que le premier");
    translate([(rack_value("width")-vq_w)/2,0,slot_z(at)]) children();
}
module ventuno_installed(hardware=true,boards=true,ssds=true,at=slot_index) {
    vq_validate() ventuno_install(at) {
        ventuno_tray();
        if(boards) vq_board_references();
        if(ssds) vq_ssd_references(hardware);
    }
}
// Coupon de jonction droite avec empreinte ouverte sur le dessus, comme le fond.
module vq_key_coupon() {
    for(piece=[0,1]) translate([piece*5,0,0]) intersection() {
        difference() {
            cube([20,42,floor_thickness]);
            translate([7,6,floor_thickness-vq_key_t-join_fit]) vq_key("joint",join_fit);
        }
        translate([-1,piece==0?-1:21+join_fit/2,-1])
            cube([22,piece==0?22-join_fit/2:22,floor_thickness+2]);
    }
    translate([32,6,0]) vq_key("joint");
}
// Plaquette + paroi avec empreintes correspondantes : poser le pied puis glisser vers la paroi.
module vq_corner_coupon() {
    difference() {
        cube([20,20,floor_thickness]);
        translate([5-join_fit,-join_fit,floor_thickness-vq_key_t-join_fit])
            cube([corner_width+2*join_fit,corner_length+2*join_fit,vq_key_t+join_fit+vq_e]);
    }
    translate([30,0,0]) difference() {
        cube([20,15,vq_front]);
        translate([5-join_fit,floor_thickness-vq_key_t-join_fit,vq_front-vq_key_t-join_fit])
            cube([corner_width+2*join_fit,corner_height+2*join_fit,vq_key_t+join_fit+vq_e]);
    }
    translate([54,0,0]) vq_corner_key();
}
// Meme hauteur, embase et profondeur borgne que les plots du fond.
module vq_mounting_coupon() {
    difference() {
        union() {
            cube([54,16,floor_thickness]);
            for(i=[0:2]) translate([9+18*i,8,floor_thickness]) vq_post_solid();
        }
        for(i=[0:2]) {
            translate([9+18*i,8,floor_thickness]) vq_post_bore(2.2+.1*i);
            translate([5+18*i,1,floor_thickness-.3]) linear_extrude(.3+vq_e)
                text(str(2.2+.1*i),size=2);
        }
    }
    translate([64,0,0]) drawer_screw_coupon(vq_front,head_diameter,head_depth);
    // Seconde rangee : bossages SSD, meme peau de fond et filetage male de 6 mm.
    translate([0,24,0]) difference() {
        union() {
            cube([54,16,floor_thickness]);
            for(i=[0:2]) translate([9+18*i,8,floor_thickness]) vq_ssd_post_solid();
        }
        for(i=[0:2]) {
            translate([9+18*i,8,floor_thickness]) vq_ssd_post_bore(2.2+.1*i);
            translate([5+18*i,1,floor_thickness-.3]) linear_extrude(.3+vq_e)
                text(str(2.2+.1*i),size=2);
        }
    }
}
module ventuno_export(selection,which=0,piece=0) {
    assert(which==0 || which==1);
    assert(piece==0 || piece==1);
    assert(len([for(p=["floor","side_panel","front","floor_key","front_key","joint_key","corner_key","coupon","key_coupon","corner_coupon"])
                if(p==selection) p])==1,"Piece VENTUNO inconnue");
    vq_validate() {
        if(selection=="floor") translate([which==0?0:-(floor_join_x+join_fit/2),
                piece==0?-vq_body_front:-vq_split_y-join_fit/2,0]) vq_floor_piece(which,piece);
        if(selection=="side_panel") {
            y0=piece==0?vq_body_front:vq_split_y+join_fit/2;
            y1=piece==0?vq_split_y-join_fit/2:vq_lip_y-join_fit;
            // Face interieure en haut : a droite, inverser aussi le sens avant/arriere.
            s=which==0?1:-1;
            multmatrix([[0,s,0,which==0?-y0:y1],
                        [0,0,1,-floor_thickness-join_fit],
                        [s,0,0,which==0?0:vq_w],[0,0,0,1]])
                vq_depth_piece(piece) vq_side(which);
        }
        if(selection=="front")
            multmatrix([[1,0,0,which==0?vq_ear:-(vq_split_x+join_fit/2)],
                        [0,0,-1,vq_h],[0,1,0,0],[0,0,0,1]]) vq_front_piece(which);
        if(selection=="floor_key") translate([floor_cross_span/2-3,0,0]) vq_key("floor");
        if(selection=="front_key") vq_key("front");
        if(selection=="joint_key") vq_key("joint");
        if(selection=="corner_key") vq_corner_key();
        if(selection=="coupon") vq_mounting_coupon();
        if(selection=="key_coupon") vq_key_coupon();
        if(selection=="corner_coupon") vq_corner_coupon();
    }
}
assert(side==0 || side==1);
assert(segment==0 || segment==1);
rack_validate() vq_validate() {
    if(part=="completed") {
        ventuno_tray();
        if(show_boards) vq_board_references();
        if(show_ssd) vq_ssd_references(show_hardware);
    }
    else if(part=="exploded") ventuno_tray(18);
    else if(part=="installed") {
        %assembly();
        for(at=ventuno_slots()) ventuno_installed(hardware=show_hardware,boards=show_boards,ssds=show_ssd,at=at);
    }
    else ventuno_export(part,side,segment);
    echo("VENTUNO : largeur, profondeur totale, hauteur",[vq_w,vq_rear,vq_h]);
    echo("Espace interieur XYZ",[vq_w-2*vq_wall,vq_lip_y-vq_body_front,vq_h-floor_thickness]);
    echo("Distance arriere tiroir / ventilateur",rack_value("fan_front")-vq_rear);
    echo("Joints fond / facade X, decalage",[floor_join_x,vq_split_x,vq_split_x-floor_join_x]);
    echo("Plots M2.5 : centres XYZ gauche / droite",[vq_mount_points(0),vq_mount_points(1)]);
    echo("Plots : hauteur / diametre / avant-trou / profondeur borgne",
         [vq_post_height(),post_diameter,post_pilot,vq_post_depth()]);
    echo("Peau sous avant-trous Arduino / jeu sous composants STEP",
         [floor_thickness+post_height-vq_post_depth(),vq_board_bounds(0)[0][2]-floor_thickness]);
    echo("SSD : centres des huit fixations XYZ",vq_ssd_mount_points());
    echo("SSD : hauteur bossage / entretoise / dessous support / dessus support",
         [vq_ssd_post_height(),ssd_standoff_height,vq_ssd_origin(0,0)[2],vq_ssd_bounds(0,0)[1][2]]);
    echo("Hauteur commune dessus SSD / Arduino avec dissipateur",vq_cooled_top_z());
    echo("SSD : jeu PCB Arduino / entre supports / facade / rebord arriere",
         [ssd_board_clearance,ssd_row_gap,vq_ssd_y(1,0)-vq_front,
          vq_lip_y-vq_ssd_y(0,1)-ssd_width]);
    if(show_boards && (part=="completed" || part=="installed")) {
        echo("Cartes : origines STEP gauche / droite",[vq_board_origin(0),vq_board_origin(1)]);
        echo("Decalage avant/arriere des PCB",vq_board_origin(1)[1]-vq_pcb_size()[1]-vq_board_origin(0)[1]);
        echo("Espace entre chants PCB",vq_board_origin(1)[0]-vq_board_origin(0)[0]-2*vq_pcb_size()[0]);
        echo("Jeu entre enveloppes completes",vq_board_bounds(1)[0][0]-vq_board_bounds(0)[1][0]);
    }
}
