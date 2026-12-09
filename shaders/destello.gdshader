// SHADER DE DESTELLO (flash) AL RECIBIR DAÑO
//
// ¿Qué es un shader?
// Es un pequeño programa que corre en la tarjeta gráfica (GPU) y decide
// el color final de cada píxel que se dibuja en pantalla. Como se ejecuta
// para todos los píxeles al mismo tiempo, es muy rápido y sirve para hacer
// efectos visuales: destellos, ondas de agua, contornos, brillos, etc.
//
// Este shader pinta el sprite de un color (blanco por defecto) según
// "intensidad": 0 = sprite normal, 1 = sprite completamente blanco.
// El script del slime sube la intensidad a 1 cuando recibe un golpe y la
// baja a 0 poco a poco, creando el típico destello de los videojuegos.

shader_type canvas_item; // canvas_item = shader para objetos 2D

// "uniform" = valor que se puede cambiar desde el Inspector o desde código
uniform vec4 color_destello : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float intensidad : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	// COLOR ya trae el color original del píxel del sprite.
	// mix() mezcla el color original con el color del destello.
	COLOR.rgb = mix(COLOR.rgb, color_destello.rgb, intensidad);
	// No tocamos COLOR.a (transparencia), así el fondo del sprite sigue invisible.
}
