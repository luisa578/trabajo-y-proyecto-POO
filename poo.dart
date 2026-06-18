void main(){

}
class Cliente {
  String id;
  String nombre;

  Cliente(this.id, this.nombre);

  void enviarNotificacion(String mensaje) {
    print(' Notificación General');
    print('Enviando a Cliente $nombre (ID: $id): $mensaje');
  }

  
  void generarFacturaPosicional(double monto, double impuesto) {
    double total = monto + impuesto;
    print('Factura Posicional de $nombre -> Base: \$$monto | Impuesto: \$$impuesto | Total: \$$total');
  }
  
  void generarFacturaNombrada({required double monto, required double impuesto, String? observaciones}) {
    double total = monto + impuesto;
    print('Factura Nombrada de $nombre -> Total: \$$total');
    if (observaciones != null) {
      print('Nota adicional: $observaciones');
    }
  }
}
class ClienteCorporativo extends Cliente {
  String nit;
  String empresa;

  ClienteCorporativo(String id, String nombre, this.nit, this.empresa) : super(id, nombre);

  @override
  void enviarNotificacion(String mensaje) {
    print('Notificación Corporativa Interna ');
    print('Destinatario Empresa: $empresa (NIT: $nit)');
    print('Atención a: $nombre');
    print('Mensaje Empresarial: $mensaje. Por favor validar con su asesor de cuenta.');
  }

  void aplicarDescuentoCorporativo() {
    print('Aplicando beneficio exclusivo: 10% de descuento en la próxima factura para $empresa.');
  }
}
class ClientePremium extends Cliente {
  int puntosFidelidad;

  ClientePremium(String id, String nombre, this.puntosFidelidad) : super(id, nombre);

  @override
  void enviarNotificacion(String mensaje) {
    print('Notificación VIP Premium ');
    print('Estimado Cliente VIP $nombre, nos complace informarle:');
    print('Notificación: $mensaje');
    print('¡Gracias por acumular $puntosFidelidad puntos prioritarios!');
  }

  void accesoAVipLounge() {
    print('Generando pase de acceso prioritario a la Sala VIP para $nombre.');
  }
}