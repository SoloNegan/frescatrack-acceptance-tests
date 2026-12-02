# language: es
@EP05 @US16 @funcional
Característica: Compartir el reporte al entregar la carga
  Como transportista
  Quiero compartir el reporte del viaje al entregar la carga
  Para demostrar que mantuve el frío

  Esquema del escenario: Compartir el reporte por el canal elegido
    Dado que el transportista marcó el viaje "<ruta>" como "Entregado"
    Cuando el transportista presiona "Compartir reporte"
    Y el transportista elige "<canal>"
    Entonces la aplicación genera un enlace al reporte del viaje
    Y la aplicación <accion>

    Ejemplos:
      | ruta           | canal         | accion                                                |
      | Ilo - Puno     | WhatsApp      | abre WhatsApp con el enlace listo para enviar         |
      | Paita - Lima   | Correo        | abre el correo con el enlace en el cuerpo del mensaje |
      | Ilo - Arequipa | Copiar enlace | copia el enlace y muestra el mensaje "Enlace copiado" |

  Escenario: Abrir el enlace recibido en modo de solo lectura
    Dado que el comerciante recibió el enlace del reporte del viaje "Ilo - Puno"
    Cuando el comerciante abre el enlace
    Entonces el sistema muestra el reporte con los siguientes datos:
      | dato                   | valor      |
      | Ruta                   | Ilo - Puno |
      | Producto               | Jurel      |
      | Tiempo fuera de rango  | 30 min     |
      | Código de verificación | FT-7Q4K-29 |
    Y el sistema no permite editar ningún dato

  Esquema del escenario: Viaje que todavía no fue entregado
    Dado que el viaje está en estado "<estado>"
    Cuando el transportista busca la opción "Compartir reporte"
    Entonces la opción aparece desactivada
    Y la aplicación muestra el mensaje "Marque el viaje como entregado para compartir el reporte"

    Ejemplos:
      | estado     |
      | Programado |
      | En curso   |
