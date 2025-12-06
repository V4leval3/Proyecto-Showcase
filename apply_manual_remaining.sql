-- Manual fixes for remaining projects with mojibake
UPDATE proyectos SET nombre = 'App Móvil de Inventario', descripcion_corta = 'Aplicación móvil para control de stocks en tiempo real', integrantes_detalle = 'Carlos Ruiz, Mariana López' WHERE id = 5;
UPDATE proyectos SET integrantes_detalle = 'María Soto, José Martín' WHERE id = 6;
UPDATE proyectos SET integrantes_detalle = 'David Chen, Patricia Gómez' WHERE id = 7;
