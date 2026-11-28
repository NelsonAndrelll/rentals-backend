-- 1. Tipos de Usuario
INSERT INTO TiposUsuario (Id, Nombre, Descripcion) VALUES
    (1, 'Administrador', 'Acceso total al sistema de gestión'),
    (2, 'Inquilino',     'Residente con contrato de alquiler vigente'),
    (3, 'Propietario',   'Dueño de una o más unidades inmobiliarias'),
    (4, 'Mantenimiento', 'Personal técnico de reparaciones'),
    (5, 'Conserje',      'Personal de vigilancia y atención en el edificio');

-- 2. Usuarios
INSERT INTO Usuarios (Id, Nombre, TipoDocumento, NumeroDocumento, Correo, UrlVoucher, ContratoPdf, TipoUsuarioId) VALUES
    (1, 'Carlos Ramírez',        'DNI', '45678912',  'carlos.ramirez@correo.pe',    'https://ejemplo.com', '/uploads/contrato-carlos-ramirez.pdf', 2),
    (2, 'María Torres',          'DNI', '47891234',  'maria.torres@correo.pe',      NULL, 'pendiente.pdf', 2),
    (3, 'Luis Fernández',        'CE',  '001234567', 'luis.fernandez@correo.pe',    NULL, '', 2),
    (4, 'Administrador General', 'DNI', '40123456',  'admin@dataverserentals.pe',   NULL, '', 1),
    (5, 'Ana Salazar',           'DNI', '43219876',  'ana.salazar@correo.pe',       NULL, '', 3);

-- 3. Edificios
INSERT INTO Edificios (Id, Nombre, Direccion, Pisos) VALUES
    (1, 'Torre Central',          'Av. Arequipa 1200',   12),
    (2, 'Residencial Miraflores', 'Calle Berlín 340',     8),
    (3, 'Edificio San Isidro',    'Av. Javier Prado 850', 15);

-- 4. Departamentos
INSERT INTO Departamentos (Id, Piso, NumeroDepartamento, AreaM2, EstadoAcabados, EdificioId) VALUES
    (1, 3, '302-A',  75.50, 'Nuevo',                 1),
    (2, 5, '501',    90.00, 'Remodelado',            1),
    (3, 2, '201-B',  62.25, 'Necesita reparaciones', 2),
    (4, 8, '804',   110.00, 'En buen estado',        3);

-- 5. Contratos
INSERT INTO Contratos (Id, DepartamentoId, UsuarioId, FechaInicioContrato, FechaFinContrato, MontoAlquiler, UrlVoucher) VALUES
    (1, 1, 1, DATEADD('DAY', -300, CURRENT_DATE), DATEADD('DAY',  45, CURRENT_DATE), 1800.00, 'https://ejemplo.com'),
    (2, 3, 2, DATEADD('DAY', -100, CURRENT_DATE), DATEADD('DAY', 260, CURRENT_DATE), 1350.50, NULL),
    (3, 4, 3, DATEADD('DAY', -340, CURRENT_DATE), DATEADD('DAY',  20, CURRENT_DATE), 2400.00, NULL);

-- 6. Medidores
INSERT INTO Medidores (Id, NumeroSerie, Tipo, DepartamentoId) VALUES
    (1, 'LZ-2026-0001', 1, 1),
    (2, 'AG-2026-0001', 2, 1),
    (3, 'GS-2026-0001', 3, 2),
    (4, 'LZ-2026-0002', 1, 3),
    (5, 'AG-2026-0002', 2, 4);

-- 7. Lecturas de Medidor
INSERT INTO LecturasMedidor (Id, MedidorId, FechaLectura, Valor) VALUES
    (1, 1, DATEADD('DAY', -60, CURRENT_TIMESTAMP), 1250.50),
    (2, 1, DATEADD('DAY', -30, CURRENT_TIMESTAMP), 1398.75),
    (3, 2, DATEADD('DAY', -30, CURRENT_TIMESTAMP),   84.20),
    (4, 3, DATEADD('DAY', -28, CURRENT_TIMESTAMP),   36.90),
    (5, 4, DATEADD('DAY',  -5, CURRENT_TIMESTAMP), 2210.00),
    (6, 5, DATEADD('DAY',  -2, CURRENT_TIMESTAMP),   61.35);

-- 8. Proveedores
INSERT INTO Proveedores (Id, Nombre, Ruc, Telefono, Correo) VALUES
    (1, 'Carlos Ramírez (Técnico General)',           '10456789012', '987654321',     'carlos.ramirez@tecnico.pe'),
    (2, 'Constructora e Inmobiliaria S.A.C.',         '20512345678', '(01) 444-5555', 'contacto@constructora.pe'),
    (3, 'Servicios Integrales de Gas y Electricidad', '20598765432', '912345678',     'ventas@serviciosintegrales.pe');

-- 9. Boletas
INSERT INTO Boletas (Id, ContratoId, FechaEmision, FechaVencimiento, ConsumoLuz, ConsumoAgua, ConsumoGas, Arbitrios, MontoTotal, Estado, FechaCreacion) VALUES
    (1, 1, DATEADD('MONTH', -1, CURRENT_TIMESTAMP), DATEADD('DAY', -23, CURRENT_TIMESTAMP), 145.30, 62.10, 38.40, 55.00, 2100.80, 0, CURRENT_TIMESTAMP),
    (2, 2, CURRENT_TIMESTAMP,                       DATEADD('DAY',   7, CURRENT_TIMESTAMP),  98.20, 45.60,  0.00, 48.75, 1543.05, 0, CURRENT_TIMESTAMP),
    (3, 3, DATEADD('MONTH', -1, CURRENT_TIMESTAMP), DATEADD('DAY', -23, CURRENT_TIMESTAMP), 210.50, 75.30, 52.80, 80.00, 2818.60, 1, CURRENT_TIMESTAMP),
    (4, 1, CURRENT_TIMESTAMP,                       DATEADD('DAY',   7, CURRENT_TIMESTAMP), 120.00, 55.00, 30.00, 55.00, 2060.00, 0, CURRENT_TIMESTAMP);

-- 10. Detalles de Boleta
INSERT INTO DetallesBoleta (Id, BoletaId, Concepto, Monto) VALUES
    (1,  1, 'Alquiler Base', 1800.00), (2,  1, 'Arbitrios Municipales', 55.00), (3,  1, 'Consumo Agua', 62.10), (4,  1, 'Consumo Luz', 145.30), (5,  1, 'Consumo Gas', 38.40),
    (6,  2, 'Alquiler Base', 1350.50), (7,  2, 'Arbitrios Municipales', 48.75), (8,  2, 'Consumo Agua', 45.60), (9,  2, 'Consumo Luz',  98.20),
    (10, 3, 'Alquiler Base', 2400.00), (11, 3, 'Arbitrios Municipales', 80.00), (12, 3, 'Consumo Agua', 75.30), (13, 3, 'Consumo Luz', 210.50), (14, 3, 'Consumo Gas', 52.80),
    (15, 4, 'Alquiler Base', 1800.00), (16, 4, 'Arbitrios Municipales', 55.00), (17, 4, 'Consumo Agua', 55.00), (18, 4, 'Consumo Luz', 120.00), (19, 4, 'Consumo Gas', 30.00);

-- 11. Pagos
INSERT INTO Pagos (Id, ContratoId, DepartamentoId, BoletaId, ConsumoLuz, ConsumoAgua, ConsumoGas, Arbitrios, MontoAbonado, SaldoPendiente, MontoTotal, VoucherPdf, UrlVoucher, FechaPago) VALUES
    (1, 3, 4, 3, 210.50, 75.30, 52.80, 80.00, 2818.60,   0.00, 2818.60, NULL, 'https://ejemplo.com', DATEADD('DAY', -10, CURRENT_TIMESTAMP)),
    (2, 1, 1, 4, 120.00, 55.00, 30.00, 55.00, 1500.00, 560.00, 2060.00, NULL, NULL,                            DATEADD('DAY',  -3, CURRENT_TIMESTAMP));

-- 12. Mantenimientos
INSERT INTO Mantenimientos (Id, Descripcion, Categoria, CostoMateriales, CostoManoObra, FechaRegistro, FechaEjecucion, FechaFinalizacion, Estado, Observaciones, DepartamentoId, EdificioId, BoletaId, ProveedorId) VALUES
    (1, 'Reparación de filtración de tubería principal',            'Correctivo', 120.50, 180.00, '2026-05-01 00:00:00', NULL,                  NULL, 'PENDIENTE',  'Usar sellador de alta resistencia', 1, 1, NULL, 1),
    (2, 'Mantenimiento preventivo de ascensor y tablero eléctrico', 'Preventivo', 350.00, 500.00, '2026-04-15 00:00:00', '2026-04-18 00:00:00', NULL, 'EN_PROCESO', 'Revisión anual obligatoria',        2, 1, NULL, 2);

-- 13. Soportes
INSERT INTO Soportes (Id, Descripcion, FechaRegistro, FechaCierre, Estado, Prioridad, Observaciones, DepartamentoId, UsuarioId, MantenimientoId) VALUES
    (1, 'Fuga en lavadero',        DATEADD('DAY',  -6, CURRENT_TIMESTAMP), NULL,                                  'PENDIENTE',  'Alta',  '',                                   1, 1, NULL),
    (2, 'Cortocircuito en cocina', DATEADD('DAY',  -4, CURRENT_TIMESTAMP), NULL,                                  'PENDIENTE',  'Alta',  '',                                   3, 2, NULL),
    (3, 'Revisión de ascensores',  DATEADD('DAY', -20, CURRENT_TIMESTAMP), NULL,                                  'EN_PROCESO', 'Media', 'Se coordinó la visita del técnico', 2, 1, 2),
    (4, 'Cambio de chapa',         DATEADD('DAY', -30, CURRENT_TIMESTAMP), DATEADD('DAY', -25, CURRENT_TIMESTAMP),'RESUELTO',   'Baja',  'Chapa reemplazada',                  1, 1, NULL);

-- 14. Encuestas
INSERT INTO Encuestas (Id, UsuarioId, Calificacion, Comentario, FechaRegistro) VALUES
    (1, 1, 5, 'Excelente atención del personal de mantenimiento.',                     DATEADD('DAY',  -6, CURRENT_TIMESTAMP)),
    (2, 2, 4, 'Buen servicio, pero la respuesta a los tickets podría ser más rápida.', DATEADD('DAY', -12, CURRENT_TIMESTAMP)),
    (3, 3, 2, 'Hubo demoras en la reparación del ascensor.',                           DATEADD('DAY', -20, CURRENT_TIMESTAMP)),
    (4, 1, 5, 'Las boletas llegan a tiempo y son claras.',                             DATEADD('DAY', -35, CURRENT_TIMESTAMP));

-- Reiniciar secuencias IDENTITY de H2 para que al crear nuevos registros desde la web no choquen los IDs
ALTER TABLE TiposUsuario ALTER COLUMN Id RESTART WITH 6;
ALTER TABLE Usuarios ALTER COLUMN Id RESTART WITH 6;
ALTER TABLE Edificios ALTER COLUMN Id RESTART WITH 4;
ALTER TABLE Departamentos ALTER COLUMN Id RESTART WITH 5;
ALTER TABLE Contratos ALTER COLUMN Id RESTART WITH 4;
ALTER TABLE Medidores ALTER COLUMN Id RESTART WITH 6;
ALTER TABLE LecturasMedidor ALTER COLUMN Id RESTART WITH 7;
ALTER TABLE Proveedores ALTER COLUMN Id RESTART WITH 4;
ALTER TABLE Boletas ALTER COLUMN Id RESTART WITH 5;
ALTER TABLE DetallesBoleta ALTER COLUMN Id RESTART WITH 20;
ALTER TABLE Pagos ALTER COLUMN Id RESTART WITH 3;
ALTER TABLE Mantenimientos ALTER COLUMN Id RESTART WITH 3;
ALTER TABLE Soportes ALTER COLUMN Id RESTART WITH 5;
ALTER TABLE Encuestas ALTER COLUMN Id RESTART WITH 5;

