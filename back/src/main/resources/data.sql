INSERT INTO usuario(username, email, password, role, premium, foto_url) VALUES
('admin', 'admin@gmail.com', '123', 'creador', TRUE, 'https://images.pexels.com/photos/10791676/pexels-photo-10791676.jpeg'),
('David Goggins', 'creador1@gmail.com', '123', 'creador', TRUE, 'https://img.nmcdn.io/e1/w:570,h:590,v:1/iava/wp-content/uploads/2024/09/David_Goggins-e1725986720286.jpg?s=b0ecf840'),
('Arda Saatçi', 'creador2@gmail.com', '123', 'creador', TRUE, 'https://www.discovergermany.com/wp-content/uploads/2024/11/Arda_Portugal_01.jpg'),
('Chris Bumstead', 'creador3@gmail.com', '123', 'creador', TRUE, 'https://upload.wikimedia.org/wikipedia/commons/7/73/Chris_Bumstead_on_Gymshark.jpg'),
('Simeon Panda', 'creador4@gmail.com', '123', 'creador', TRUE, 'https://cdn.prod.website-files.com/63b9c43cf803b0331540fa68/66c2b821f5796de9df33076b_Simeon%20Panda.png'),
('Jeff Seid', 'creador5@gmail.com', '123', 'creador', TRUE, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-DX6va4evuJ_YkKJ3d7ceygBWQwgGsqrhFw&s'),
('Joe Wicks', 'creador6@gmail.com', '123', 'creador', TRUE, 'https://pbs.twimg.com/profile_images/1453842688273715202/BUZ6drp7_400x400.jpg'),
('Dean Karnazes', 'creador7@gmail.com', '123', 'creador', TRUE, 'https://s3.amazonaws.com/tesla-media/speaker_media/asset/22150/portrait_xl_70_22150.jpg'),
('Rich Froning', 'creador8@gmail.com', '123', 'creador', TRUE, 'https://upload.wikimedia.org/wikipedia/commons/c/c9/Rich_Froning_at_Wodapalooza_2019.jpg'),
('Jocko Willink', 'creador9@gmail.com', '123', 'creador', TRUE, 'https://i.insider.com/67195d7d9b3250dbbce9a121?width=700'),
('Ross Edgley', 'creador10@gmail.com', '123', 'creador', TRUE, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrhLS34nF4G8d2R69_aGixp0sM4-_XPmDNoA&s'),
('Courtney Dauwalter', 'creador11@gmail.com', '123', 'creador', TRUE, 'https://cdn.shopify.com/s/files/1/0591/9493/articles/Courtney-Dauwalter.jpg?v=1625646452'),
('Michelle Lewin', 'creador12@gmail.com', '123', 'creador', TRUE, 'https://www.tvmasmagazine.com/wp-content/uploads/2018/08/Michelle-Lewin.jpg'),
('Sebastian', 'usuario1@gmail.com', '123', 'usuario', FALSE, 'https://images.pexels.com/photos/220383/pexels-photo-220383.jpeg'),
('Carlos', 'usuario2@gmail.com', '123', 'usuario', TRUE, 'https://images.pexels.com/photos/936094/pexels-photo-936094.jpeg');

INSERT INTO feed_item(tipo, url, descripcion, usuario_id) VALUES
('imagen', 'https://i.scdn.co/image/ab6765630000ba8aa303fc20c60b29916ed99b82', 'Entrenando al aire libre 🌄', 2),
('imagen', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTd8FsOu3-mUmSVYIlVTf49m5tcgSqKSie3Q&s', 'Mi evolucion 🏋️', 2),
('video', 'https://www.youtube.com/embed/jYwHKLo75kc', 'Rutina de fuerza 💪', 3),
('video', 'https://www.youtube.com/embed/Y6xCSZzfP5Y', 'Terapia desgarro muscular ❤️‍🩹', 3),
('imagen', 'https://images.pexels.com/photos/1552242/pexels-photo-1552242.jpeg', 'Mentalidad y enfoque total 🧠🔥', 2),
('imagen', 'https://images.pexels.com/photos/841130/pexels-photo-841130.jpeg', 'Fuerza total en el gym 💪', 2),
('video', 'https://www.youtube.com/embed/v1_iuzYdndk', 'Entrenamiento extremo full body 🏋️', 3),
('video', 'https://www.youtube.com/embed/jYwHKLo75kc', 'Rutina de fuerza avanzada ⚡', 3),
('imagen', 'https://images.pexels.com/photos/3823207/pexels-photo-3823207.jpeg', 'Día de cardio y resistencia 🏃‍♂️', 4),
('video', 'https://www.youtube.com/embed/Y6xCSZzfP5Y', 'Terapia post entrenamiento 🧘', 5),
('imagen', 'https://images.pexels.com/photos/416778/pexels-photo-416778.jpeg', 'Alimentación saludable para atletas 🥗', 6),
('imagen', 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1f/USMC-Rich_Froning_Jr.jpg/250px-USMC-Rich_Froning_Jr.jpg', 'Motivación para seguir 💥', 9),
('video', 'https://www.youtube.com/embed/VHyGqsPOUHs', 'Entrena como un profesional 🔥', 11),
('imagen', 'https://images.pexels.com/photos/4754142/pexels-photo-4754142.jpeg', 'Resultados después de 8 semanas 🏆', 13);


INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Mentalidad Inquebrantable', 'Curso sobre disciplina y fortaleza mental con David Goggins', 
'https://images.pexels.com/photos/1552242/pexels-photo-1552242.jpeg',
'https://www.youtube.com/embed/78I9VwzKZ0I', true, 2),

('Fuerza Total', 'Rutinas de entrenamiento extremo para todo el cuerpo', 
'https://images.pexels.com/photos/841130/pexels-photo-841130.jpeg',
'https://www.youtube.com/embed/8YlTRlTChz0', false, 2),

('Ultramaratón 3000K', 'Entrenamiento y preparación mental con Arda Saatçi', 
'https://images.pexels.com/photos/1199590/pexels-photo-1199590.jpeg',
'https://www.youtube.com/embed/XYeD5yJvJ7s', true, 3),

('Correr sin límites', 'Guía para resistencia física y mental', 
'https://images.pexels.com/photos/3763875/pexels-photo-3763875.jpeg',
'https://www.youtube.com/embed/1GzHhVZ0JbQ', false, 3);

-- =============================
-- ARDA SAATÇI (id = 3)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Energía sin límites', 'Aprende cómo mantener la motivación y el rendimiento a largo plazo.', 
'https://images.pexels.com/photos/3757376/pexels-photo-3757376.jpeg',
'https://www.youtube.com/embed/a6fZ3Yc3Lk4', false, 3),

('Rendimiento extremo', 'Secretos de la preparación física avanzada con Arda Saatçi.', 
'https://images.pexels.com/photos/1229356/pexels-photo-1229356.jpeg',
'https://www.youtube.com/embed/WkA_dgDuM0k', true, 3),

('Resistencia total', 'Mejora tu capacidad de correr largas distancias sin agotarte.', 
'https://images.pexels.com/photos/2402777/pexels-photo-2402777.jpeg',
'https://www.youtube.com/embed/6k5LlyGZq1k', false, 3);

-- =============================
-- CHRIS BUMSTEAD (id = 4)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Física de Campeón', 'Construye una figura clásica y simétrica con el método Bumstead.', 
'https://images.pexels.com/photos/2261485/pexels-photo-2261485.jpeg',
'https://www.youtube.com/embed/Bd4N4ZlX0Hk', true, 4),

('Entrena como un Mr. Olympia', 'Rutina completa de volumen y fuerza.', 
'https://images.pexels.com/photos/841130/pexels-photo-841130.jpeg',
'https://www.youtube.com/embed/tXy3bM6MnDk', false, 4),

('Fuerza y control', 'Ejercicios de precisión y técnica avanzada en el gimnasio.', 
'https://images.pexels.com/photos/136404/pexels-photo-136404.jpeg',
'https://www.youtube.com/embed/5g5tBo8A7Tg', false, 4);

-- =============================
-- SIMEON PANDA (id = 5)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Entrena duro o vete a casa', 'El método Simeon Panda para un físico imponente.', 
'https://images.pexels.com/photos/2261482/pexels-photo-2261482.jpeg',
'https://www.youtube.com/embed/tKzO3QbGgE0', true, 5),

('Cuerpo de acero', 'Entrenamiento funcional para fuerza total.', 
'https://images.pexels.com/photos/6456155/pexels-photo-6456155.jpeg',
'https://www.youtube.com/embed/gpPgQjRaFcs', false, 5),

('Fuerza sin límites', 'Ejercicios compuestos para mejorar rendimiento y masa.', 
'https://images.pexels.com/photos/3838389/pexels-photo-3838389.jpeg',
'https://www.youtube.com/embed/H8I-Q-r3pTw', false, 5);

-- =============================
-- JEFF SEID (id = 6)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('El arte del físico estético', 'Secretos de Jeff Seid para mantener un cuerpo equilibrado.', 
'https://images.pexels.com/photos/799191/pexels-photo-799191.jpeg',
'https://www.youtube.com/embed/DpZuP0m3B08', true, 6),

('Rutina estética diaria', 'Entrenamiento completo para definición y simetría.', 
'https://images.pexels.com/photos/1552103/pexels-photo-1552103.jpeg',
'https://www.youtube.com/embed/T9gJxG1g3gA', false, 6),

('Mentalidad del éxito', 'Cómo Jeff Seid se mantiene competitivo y enfocado.', 
'https://images.pexels.com/photos/2261483/pexels-photo-2261483.jpeg',
'https://www.youtube.com/embed/xvUrY43y7aY', true, 6);

-- =============================
-- JOE WICKS (id = 7)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('HIIT para principiantes', 'Entrenamientos de alta intensidad para todos los niveles.', 
'https://images.pexels.com/photos/1552249/pexels-photo-1552249.jpeg',
'https://www.youtube.com/embed/b2Vv5vLs8l8', false, 7),

('Comidas rápidas saludables', 'Recetas fáciles y nutritivas con Joe Wicks.', 
'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg',
'https://www.youtube.com/embed/ZBqYl6pB6JE', false, 7),

('Energía para todo el día', 'Mejora tu vitalidad y estado de ánimo con el ejercicio.', 
'https://images.pexels.com/photos/3823021/pexels-photo-3823021.jpeg',
'https://www.youtube.com/embed/XAj5M8vV0oQ', true, 7);

-- =============================
-- DEAN KARNAZES (id = 8)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Correr sin parar', 'Domina la técnica y mentalidad para correr largas distancias.', 
'https://images.pexels.com/photos/1199590/pexels-photo-1199590.jpeg',
'https://www.youtube.com/embed/jPKcYZxZP0A', false, 8),

('Entrenamiento de resistencia', 'Métodos de Dean para desarrollar una resistencia inagotable.', 
'https://images.pexels.com/photos/1552108/pexels-photo-1552108.jpeg',
'https://www.youtube.com/embed/Ww0g8c8fUDo', true, 8),

('Más allá del límite', 'Estrategias mentales para no rendirte jamás.', 
'https://images.pexels.com/photos/3601094/pexels-photo-3601094.jpeg',
'https://www.youtube.com/embed/RpFFN1vCr8k', true, 8);

-- =============================
-- RICH FRONING (id = 9)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('CrossFit para todos', 'Iníciate en el mundo del CrossFit con el campeón Rich Froning.', 
'https://images.pexels.com/photos/6550845/pexels-photo-6550845.jpeg',
'https://www.youtube.com/embed/wP7GEKx7EAw', false, 9),

('Potencia funcional', 'Ejercicios para fuerza real y rendimiento total.', 
'https://images.pexels.com/photos/1552242/pexels-photo-1552242.jpeg',
'https://www.youtube.com/embed/FYrZyqEcsOE', false, 9),

('Competir como un profesional', 'Entrenamiento de élite para alcanzar tu máximo nivel.', 
'https://images.pexels.com/photos/2261484/pexels-photo-2261484.jpeg',
'https://www.youtube.com/embed/WbEmsbP8L4s', true, 9);

-- =============================
-- JOCKO WILLINK (id = 10)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Disciplina = Libertad', 'El poder de la autodisciplina según Jocko Willink.', 
'https://images.pexels.com/photos/2834919/pexels-photo-2834919.jpeg',
'https://www.youtube.com/embed/ljqra3BcqWM', true, 10),

('Entrena como un soldado', 'Ejercicios funcionales inspirados en entrenamiento militar.', 
'https://images.pexels.com/photos/799191/pexels-photo-799191.jpeg',
'https://www.youtube.com/embed/B5Z_c-DWD6o', false, 10),

('Liderazgo personal', 'Cómo tomar control total de tu vida y tus decisiones.', 
'https://images.pexels.com/photos/414029/pexels-photo-414029.jpeg',
'https://www.youtube.com/embed/3AAzA8B5vBI', true, 10);

-- =============================
-- ROSS EDGLEY (id = 11)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Natación extrema', 'Técnicas de resistencia para largas travesías acuáticas.', 
'https://images.pexels.com/photos/1552102/pexels-photo-1552102.jpeg',
'https://www.youtube.com/embed/CxM9B3qZ9Bg', true, 11),

('Entrenamiento híbrido', 'Combina fuerza, resistencia y movilidad como Ross Edgley.', 
'https://images.pexels.com/photos/799160/pexels-photo-799160.jpeg',
'https://www.youtube.com/embed/PGXnQStJrOk', false, 11),

('Cuerpo a prueba de todo', 'Entrenamientos funcionales de cuerpo completo.', 
'https://images.pexels.com/photos/1552106/pexels-photo-1552106.jpeg',
'https://www.youtube.com/embed/M2YJ5aG3rJY', false, 11);

-- =============================
-- COURTNEY DAUWALTER (id = 12)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Ultramaratón sin miedo', 'La preparación física y mental para ultramaratones extremos.', 
'https://images.pexels.com/photos/3601094/pexels-photo-3601094.jpeg',
'https://www.youtube.com/embed/6kAo6IRWm_o', true, 12),

('Corre con propósito', 'Cómo disfrutar las carreras largas sin agotarte.', 
'https://images.pexels.com/photos/1199590/pexels-photo-1199590.jpeg',
'https://www.youtube.com/embed/AxVgO2n5kPI', false, 12),

('Gestión del dolor', 'Aprende a correr a través del cansancio y la incomodidad.', 
'https://images.pexels.com/photos/1552103/pexels-photo-1552103.jpeg',
'https://www.youtube.com/embed/XhBXLQ3dDa8', false, 12);

-- =============================
-- MICHELLE LEWIN (id = 13)
-- =============================
INSERT INTO curso (titulo, descripcion, miniatura_url, contenido_url, es_premium, usuario_id) VALUES
('Glúteos de acero', 'Rutina completa para tonificar y fortalecer glúteos.', 
'https://images.pexels.com/photos/3757375/pexels-photo-3757375.jpeg',
'https://www.youtube.com/embed/2fXyHqjVoz4', true, 13),

('Entrenamiento en casa', 'Ejercicios simples para mantenerte en forma sin gimnasio.', 
'https://images.pexels.com/photos/4498606/pexels-photo-4498606.jpeg',
'https://www.youtube.com/embed/HZB9RtfXbFg', false, 13),

('Nutrición fitness', 'Plan alimenticio para tonificar y reducir grasa.', 
'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg',
'https://www.youtube.com/embed/8zX5vEKhOPk', false, 13);


