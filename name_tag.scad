// Customizable name tag
// Adjust parameters in the Customization section to personalize.

// --- Customization ---
name_text = "Your Name";      // Text shown on the tag
font_name = "Liberation Sans:style=Bold";
text_size = 18;                // Font size for name
text_depth = 2;                // Height of raised text
base_thickness = 2.4;          // Thickness of tag base
padding = 6;                   // Space around text
corner_radius = 6;             // Rounded corner radius
hole_diameter = 4;             // Lanyard hole diameter
hole_margin = 4;               // Margin from edge to hole center

// --- Derived values ---
text_dims = text_metrics(name_text, size=text_size, font=font_name);
base_width = text_dims[0] + padding * 2;
base_height = text_dims[1] + padding * 2;

// --- Helpers ---
module rounded_rect(w, h, r) {
    r = min(r, min(w, h) / 2);
    hull() {
        translate([r, r, 0]) circle(r=r, $fn=48);
        translate([w - r, r, 0]) circle(r=r, $fn=48);
        translate([r, h - r, 0]) circle(r=r, $fn=48);
        translate([w - r, h - r, 0]) circle(r=r, $fn=48);
    }
}

module base_plate() {
    linear_extrude(height=base_thickness)
        rounded_rect(base_width, base_height, corner_radius);
}

module name_text_3d() {
    linear_extrude(height=text_depth)
        text(name_text,
             size=text_size,
             font=font_name,
             halign="center",
             valign="center");
}

// --- Build ---
// Base with lanyard hole
union() {
    difference() {
        base_plate();
        translate([hole_margin + hole_diameter / 2, base_height - hole_margin - hole_diameter / 2, 0])
            cylinder(h=base_thickness + 0.2, d=hole_diameter, $fn=48);
    }

    translate([base_width / 2, base_height / 2, base_thickness])
        name_text_3d();
}
