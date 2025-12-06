-- Fix UTF-8 encoding issues in proyectos table

UPDATE proyectos SET descripcion_corta = 'App web para gestión' WHERE id = 1;
UPDATE proyectos SET descripcion_corta = 'Sistema de inventario' WHERE id = 2;
UPDATE proyectos SET descripcion_corta = 'App móvil educativa' WHERE id = 3;
UPDATE proyectos SET descripcion_corta = 'Plataforma web para gestión colaborativa de proyectos estudiantiles' WHERE id = 4;
UPDATE proyectos SET descripcion_corta = 'Aplicación móvil para control de stocks en tiempo real' WHERE id = 5;
UPDATE proyectos SET descripcion_corta = 'Sistema de analítica para visualizar datos de desempeño estudiantil' WHERE id = 6;
UPDATE proyectos SET descripcion_corta = 'Arquitectura de microservicios con seguridad OAuth2 y JWT' WHERE id = 7;
UPDATE proyectos SET descripcion_corta = 'Editor de código en tiempo real para pares de programadores' WHERE id = 8;
UPDATE proyectos SET nombre = 'Gestor de Proyectos Web', descripcion_corta = 'Plataforma web para gestión colaborativa' WHERE id = 9;
UPDATE proyectos SET nombre = 'App Móvil Inventario', descripcion_corta = 'Control de stocks en tiempo real' WHERE id = 10;
UPDATE proyectos SET nombre = 'Dashboard Analytics', descripcion_corta = 'Sistema de analítica educativo' WHERE id = 11;
UPDATE proyectos SET nombre = 'ParkingTec: Gestor de Estacionamiento Inteligente', 
  descripcion_corta = 'Sistema de control de acceso y ocupación en tiempo real para estacionamientos usando sensores y MQTT.',
  tecnologias_usadas = 'ESP32, Sensor Ultrasónico, Servomotor, MQTT, Node-RED, Certificados SSL'
  WHERE id = 12;
UPDATE proyectos SET nombre = 'Campus Virtual 3D: Tecsup XR',
  descripcion_corta = 'Modelo inmersivo del campus de Tecsup utilizando realidad virtual para visitas guiadas y simulación de laboratorios.',
  tecnologias_usadas = 'Blender, Unity, Spatial, WebXR, C#'
  WHERE id = 13;
UPDATE proyectos SET nombre = 'Control de LED con Arduino',
  descripcion_corta = 'Sistema simple de control de LED RGB mediante botones y Arduino.',
  tecnologias_usadas = 'Arduino, C++, Protoboard, LED RGB'
  WHERE id = 14;
UPDATE proyectos SET nombre = 'AlphaKids: Plataforma interactiva para aprendizaje temprano',
  descripcion_corta = 'Aplicación móvil educativa orientada a niños de educación inicial, diseñada para reforzar conceptos básicos mediante actividades interactivas.',
  tecnologias_usadas = 'Android Studio, Firebase (Authentication, Firestore, Storage)'
  WHERE id = 15;
UPDATE proyectos SET nombre = 'AirGuardNet: Sistema Wearable IoT para Monitoreo de Polvo Respirable en Minería',
  descripcion_corta = 'Dispositivo portátil inteligente que mide PM2.5 y PM10 en tiempo real, enviando alertas a un dashboard web.',
  tecnologias_usadas = 'ESP32, Sensor óptico PMS5003, LEDs de alerta, Buzzer, Next.js, Django, Neon (PostgreSQL)'
  WHERE id = 16;
