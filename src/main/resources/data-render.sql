INSERT INTO TiposUsuario (Id, Nombre, Descripcion) VALUES (1, 'Administrador', 'Administrador general');
INSERT INTO TiposUsuario (Id, Nombre, Descripcion) VALUES (2, 'Inquilino', 'Inquilino registrado');

INSERT INTO Usuarios (Id, Nombre, TipoDocumento, NumeroDocumento, Correo, UrlVoucher, ContratoPdf, TipoUsuarioId)
VALUES (1, 'Administrador General', 'DNI', '40123456', 'admin@dataverserentals.pe', NULL, '', 1);

INSERT INTO Usuarios (Id, Nombre, TipoDocumento, NumeroDocumento, Correo, UrlVoucher, ContratoPdf, TipoUsuarioId)
VALUES (2, 'Carlos Ramirez', 'DNI', '45678912', 'carlos.ramirez@correo.pe', NULL, '', 2);
