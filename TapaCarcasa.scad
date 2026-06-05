// ========================================================================
// TAPA SUPERIOR (CON ESPACIO PARA BOCINA DE 69x45mm)
// ========================================================================

/* [Dimensiones Compatibles con la Consola] */
ancho_x = 90;         // Ancho optimizado a la pantalla
profundidad_y = 50;   // Ajustado a 50mm para que quepa la bocina de 45mm
grosor_pared = 2;     // Grosor de las paredes
radio_esquinas = 4;   // Redondeado de esquinas

/* [Dimensiones de la Tapa] */
grosor_tapa = 2;      // Grosor del techo de la tapa
alto_pestana = 4;     // Altura de la pestaña que entra a presión en la torre

/* [Dimensiones de la Bocina] */
bocina_x = 69;        // Largo de la bocina
bocina_y = 45;        // Ancho de la bocina
bocina_r = 5;         // Radio de las esquinas de la ventana

/* [Calidad] */
$fn = 60;

// --- TECHO DE LA TAPA ---
module tapa_base() {
    hull() {
        translate([ancho_x/2 - radio_esquinas, profundidad_y/2 - radio_esquinas, 0]) 
            cylinder(h = grosor_tapa, r = radio_esquinas);
        translate([-ancho_x/2 + radio_esquinas, profundidad_y/2 - radio_esquinas, 0]) 
            cylinder(h = grosor_tapa, r = radio_esquinas);
        translate([ancho_x/2 - radio_esquinas, -profundidad_y/2 + radio_esquinas, 0]) 
            cylinder(h = grosor_tapa, r = radio_esquinas);
        translate([-ancho_x/2 + radio_esquinas, -profundidad_y/2 + radio_esquinas, 0]) 
            cylinder(h = grosor_tapa, r = radio_esquinas);
    }
}

// --- PESTAÑA DE ENSAMBLE (Entra en la carcasa) ---
module pestana_interior() {
    translate([0, 0, -alto_pestana])
    hull() {
        translate([ancho_x/2 - grosor_pared - (radio_esquinas-1), profundidad_y/2 - grosor_pared - (radio_esquinas-1), 0]) 
            cylinder(h = alto_pestana, r = radio_esquinas - 1);
        translate([-ancho_x/2 + grosor_pared + (radio_esquinas-1), profundidad_y/2 - grosor_pared - (radio_esquinas-1), 0]) 
            cylinder(h = alto_pestana, r = radio_esquinas - 1);
        translate([ancho_x/2 - grosor_pared - (radio_esquinas-1), -profundidad_y/2 + grosor_pared + (radio_esquinas-1), 0]) 
            cylinder(h = alto_pestana, r = radio_esquinas - 1);
        translate([-ancho_x/2 + grosor_pared + (radio_esquinas-1), -profundidad_y/2 + grosor_pared + (radio_esquinas-1), 0]) 
            cylinder(h = alto_pestana, r = radio_esquinas - 1);
    }
}

// --- PERFORACIÓN PARA LA BOCINA ---
module ventana_bocina() {
    // Genera un corte que atraviesa tanto la tapa como la pestaña interior
    translate([0, 0, -alto_pestana - 1])
    hull() {
        for (tx = [-1, 1]) {
            for (ty = [-1, 1]) {
                translate([tx * (bocina_x/2 - bocina_r), ty * (bocina_y/2 - bocina_r), 0])
                    cylinder(h = grosor_tapa + alto_pestana + 2, r = bocina_r);
            }
        }
    }
}

// --- ENSAMBLE FINAL DE LA TAPA ---
difference() {
    union() {
        tapa_base();
        pestana_interior();
    }
    ventana_bocina();
}

// --- VERIFICACIÓN AUTOMÁTICA ---
echo("--- MEDIDAS DE LA TAPA ---");
echo("Ancho exterior (X):", ancho_x, "mm");
echo("Fondo exterior (Y):", profundidad_y, "mm");
echo("Espacio interior disponible para la bocina (Y):", profundidad_y - (grosor_pared * 2), "mm");