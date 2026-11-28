INSERT INTO TiposUsuario (Id, Nombre, Descripcion) VALUES (1, 'Administrador', 'Administrador general del sistema');
INSERT INTO TiposUsuario (Id, Nombre, Descripcion) VALUES (2, 'Inquilino', 'Inquilino registrado');

INSERT INTO Usuarios (Id, Nombre, TipoDocumento, NumeroDocumento, Correo, UrlVoucher, ContratoPdf, TipoUsuarioId)
VALUES (1, 'Administrador Dataverse', 'DNI', '12345678', 'admin@dataverserentals.pe', NULL, 'pendiente.pdf', 1);

INSERT INTO Usuarios (Id, Nombre, TipoDocumento, NumeroDocumento, Correo, UrlVoucher, ContratoPdf, TipoUsuarioId)
VALUES (2, 'Carlos Ramirez', 'DNI', '87654321', 'carlos.ramirez@correo.pe', NULL, 'pendiente.pdf', 2);

INSERT INTO Usuarios (Id, Nombre, TipoDocumento, NumeroDocumento, Correo, UrlVoucher, ContratoPdf, TipoUsuarioId)
VALUES (3, 'Maria Torres', 'DNI', '11223344', 'maria.torres@correo.pe', NULL, 'pendiente.pdf', 2);

INSERT INTO Usuarios (Id, Nombre, TipoDocumento, NumeroDocumento, Correo, UrlVoucher, ContratoPdf, TipoUsuarioId)
VALUES (4, 'Luis Fernandez', 'DNI', '44332211', 'luis.fernandez@correo.pe', NULL, 'pendiente.pdf', 2);
