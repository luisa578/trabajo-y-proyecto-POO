
### ¿Qué es?
La sobreescritura de métodos  una característica fundamental de la Programación Orientada a Objetos (POO) que permite a una subclase (clase hija) proporcionar una implementación específica de un método que ya está definido en su superclase (clase padre).

### ¿Para qué sirve?
Sirve para especializar el comportamiento de las clases hijas. Permite que diferentes objetos respondan al mismo llamado de un método de formas completamente distintas, adaptándose a las necesidades particulares de cada subclase sin alterar la estructura de la clase base.

### Uso de `@override` en Dart
una buena práctica  que se coloca justo encima del método en la clase hija. Su función principal es indicar explícitamente que se está sustituyendo un método de la clase padre. Si por error tipográfico escribes mal el nombre del método en la clase hija, el compilador de Dart generará un error gracias a esta anotación, evitando fallos en tiempo de ejecución.

### Ejemplo Funcional
class MetodoPago {
  void procesarPago(double monto) {
    print('Procesando pago general de \$$monto');
  }
}

class PagoTarjeta extends MetodoPago {
  @override
  void procesarPago(double monto) {
    print('Procesando pago con tarjeta de \$$monto (Se aplica comisión del 2%)');
  }
}
### Polimorfismo
​El polimorfismo "muchas formas" es la capacidad que tienen diferentes objetos de responder al mismo mensaje o método de formas diversas. Permite tratar a objetos de diferentes subclases como si fueran de una clase madre común, ocultando los detalles de la implementación particular.

### ​Uso de una variable de tipo padre que almacena objetos hijos
​En Dart, gracias a la herencia, una variable declarada con el tipo de la superclase puede almacenar de forma nativa cualquier instancia de sus subclases.
MetodoPago miPago = PagoTarjeta(); // Totalmente válido
### Ejecución dinámica de métodos
Cuando se invoca un método sobre una variable de tipo padre que contiene un objeto hijo, Dart decide en tiempo de ejecución qué versión del método ejecutar (enlace dinámico). Ejecutará el método sobreescrito en la clase hija real, no el de la clase padre.

### ​Casting en Dart (as e is)
​is (Operador de tipo): Se utiliza para verificar si un objeto es de un tipo específico en tiempo de ejecución. Retorna un valor booleano (true o false).

​as (Operador de casting): Se utiliza para forzar a Dart a tratar un objeto como si fuera de un tipo más específico (subclase), permitiendo acceder a los atributos o métodos exclusivos de esa clase hija que no existen en la clase padre.

### ​Ejemplo Práctico
void ejecutarProceso(MetodoPago pago) {
  pago.procesarPago(100.0); // Ejecución dinámica
  
  if (pago is PagoTarjeta) {
    // Verificación con 'is' y casting seguro con 'as'
    PagoTarjeta tarjeta = pago as PagoTarjeta;
    print('Operación verificada para tarjeta.');
  }
}
### Parámetros en Dart
​Son los parámetros tradicionales donde el orden en el que se declaran define el orden en el que se deben pasar los argumentos al invocar la función o método.
​Sintaxis: void configurar(String nombre, int edad) {}
​Obligatoriedad: Por defecto son obligatorios a menos que se encierren en corchetes [] para hacerlos opcionales.

### ​Parámetros Nombrados
​Son parámetros que se encierran entre llaves {}. Al invocar la función, se debe especificar explícitamente el nombre del parámetro seguido de dos puntos y su valor. El orden en que se envíen no importa.
​Sintaxis: void configurar({required String nombre, int? edad}) {}
​Obligatoriedad: Por defecto son opcionales (deben permitir nulos ? o tener un valor por defecto), a menos que se les anteponga la palabra clave required.

### ​Parámetros Opcionales
​Dart permite definir parámetros que el usuario puede omitir al invocar la función:
​Posicionales opcionales: Encerrados en []. Ejemplo: void registrar(String usuario, [String? correo])
​Nombrados opcionales: Por defecto en {} si no llevan required. Ejemplo: void notificar({String? asunto})

### ​Diferencias y Casos de Uso
​Posicionales: Ideales cuando la función tiene pocos parámetros (1 o 2) y su significado es obvio por el contexto (ej. calcularArea(double ancho, double alto)).

​Nombrados: Ideales cuando una función tiene 3 o más parámetros, o cuando varios de ellos son opcionales. Aumentan drásticamente la legibilidad del código (ej. CrearUsuario(nombre: 'Juan', rol: 'Admin', activo: true)).
