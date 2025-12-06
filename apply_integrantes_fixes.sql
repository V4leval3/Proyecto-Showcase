-- Heuristic fixes for integrantes_detalle and leftover mojibake
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Dise??o', 'Diseño') WHERE integrantes_detalle LIKE '%Dise??o%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Dise??o y Desarrollo', 'Diseño y Desarrollo') WHERE integrantes_detalle LIKE '%Dise??o y Desarrollo%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Mar??a', 'María') WHERE integrantes_detalle LIKE '%Mar??a%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Jos??', 'José') WHERE integrantes_detalle LIKE '%Jos??%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Garc??a', 'García') WHERE integrantes_detalle LIKE '%Garc??a%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Ra??l', 'Raúl') WHERE integrantes_detalle LIKE '%Ra??l%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Huam??n', 'Huamán') WHERE integrantes_detalle LIKE '%Huam??n%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Ch??vez', 'Chávez') WHERE integrantes_detalle LIKE '%Ch??vez%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'D??az', 'Díaz') WHERE integrantes_detalle LIKE '%D??az%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Llanos Garcia, Diego Ra??l', 'Llanos Garcia, Diego Raúl') WHERE integrantes_detalle LIKE '%Llanos Garcia, Diego Ra??l%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Ju??o', 'Julio') WHERE integrantes_detalle LIKE '%Ju??o%';
UPDATE proyectos SET integrantes_detalle = REPLACE(integrantes_detalle, 'Sullca Huam??n', 'Sullca Huamán') WHERE integrantes_detalle LIKE '%Sullca Huam??n%';
UPDATE proyectos SET descripcion_corta = REPLACE(descripcion_corta, 'm??vil', 'móvil') WHERE descripcion_corta LIKE '%m??vil%';
UPDATE proyectos SET descripcion_corta = REPLACE(descripcion_corta, 'M??vil', 'Móvil') WHERE descripcion_corta LIKE '%M??vil%';
UPDATE proyectos SET tecnologias_usadas = REPLACE(tecnologias_usadas, 'Dise??o', 'Diseño') WHERE tecnologias_usadas LIKE '%Dise??o%';
