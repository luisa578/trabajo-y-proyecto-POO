# Análisis y Argumentación de Código

## 1. ¿Qué hace cada clase y por qué fue diseñada así?
  **`Cliente` (Clase Padre):** Diseñada para centralizar las propiedades y comportamientos comunes de cualquier cliente del sistema (como el `id`, el `nombre` y la gestión básica de facturación). Sirve como molde base.
  **`ClienteCorporativo` (Clase Hija 1):** Extiende de `Cliente`. Se diseñó para modelar entidades de tipo empresa, añadiendo atributos corporativos exclusivos como `nit` y `empresa`, así como lógicas de descuentos institucionales.
  **`ClientePremium` (Clase Hija 2):** Extiende de `Cliente`. Se diseñó para personas naturales dentro de un programa de lealtad, manejando la acumulación de `puntosFidelidad` y servicios VIP exclusivos.

## 2. ¿Qué pasaría si eliminas `@override`?
Si se elimina la palabra clave `@override`, el código **seguiría compilando y funcionando perfectamente** en Dart, siempre y cuando los nombres de los métodos coincidan exactamente. Sin embargo, se perdería la protección del compilador. Si en el futuro se llega a cambiar el nombre del método en la clase padre (ej: de `enviarNotificacion` a `mandarMensaje`), las clases hijas quedarían con un método huérfano que nunca se ejecutaría polimórficamente, y Dart no nos daría ninguna advertencia del error cometido.

## 3. Explica en tus palabras cómo funciona el polimorfismo en tu código.
En este código, el polimorfismo funciona al agrupar diferentes tipos de clientes en una única lista de tipo genérico `List<Cliente>`. Cuando el ciclo `for` recorre la lista y llama al método `cliente.enviarNotificacion(...)`, la variable `cliente` cambia de forma dinámicamente en cada iteración. Dart no ejecuta el método del padre a ciegas, sino que interroga al objeto real en memoria y ejecuta la versión personalizada (la sobreescrita) de la corporación o del cliente VIP automáticamente.

## 4. ¿Dónde aplicaste casting y por qué fue necesario?
El casting se aplicó dentro del ciclo `for`, específicamente usando `cliente as ClienteCorporativo` y `cliente as ClientePremium`. 
Fue estrictamente necesario porque cuando los objetos están almacenados dentro de una lista de tipo padre (`Cliente`), Dart "olvida" temporalmente sus características particulares de hijos. Para poder invocar los métodos exclusivos como `aplicarDescuentoCorporativo()` o `accesoAVipLounge()`, debemos forzar al compilador mediante el casting (`as`) a reconocer la identidad detallada del objeto, habiendo validado previamente con el operador `is`.

## 5. ¿Qué diferencia real viste entre parámetros nombrados y posicionales?
   **Posicionales (`generarFacturaPosicional`):** Obligan al desarrollador a saberse de memoria el orden exacto de los datos. Invocar `(50000, 9500)` puede ser confuso para otra persona porque no se sabe a simple vista cuál es el impuesto y cuál la base sin mirar la definición del método.
  **Nombrados (`generarFacturaNombrada`):** El código al invocarlo es auto-explicativo: `monto: 100000, impuesto: 19000`. No importa qué parámetro pongas primero, previene errores humanos de digitación cruzada y permite documentar opciones adicionales sin alterar a los clientes obligatorios.

## 6. Modificación del Código en Vivo

### Cambio del comportamiento de una clase hija:
Si modificamos la clase `ClientePremium` para añadir una penalización o cambiar su mensaje si los puntos son inferiores a 500:

@override
void enviarNotificacion(String mensaje) {
  print('--- Notificación VIP Premium ---');
  if (puntosFidelidad < 500) {
    print('Atención $nombre: Su categoría VIP está en riesgo por bajos puntos.');
  } else {
    print('Estimado Cliente VIP $nombre, disfrutando de categoría Premium.');
  }
  print('Mensaje: $mensaje');
}