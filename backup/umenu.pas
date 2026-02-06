unit UMenu;

{$mode objfpc}{$H+}
{$codepage utf8}

interface

uses
  Classes, SysUtils, Crt, UValidacion;


procedure MenuPrincipal;


implementation


const
    ANCHO_PANTALLA = 80;
    COLUMNA_INICIO = 10;

procedure CentrarEscribir(Texto: string);
//procedimiento para escribir texto centrado
var
    X, Y: Integer;
begin
    Y := WhereY; // obtiene fila actual

    // 1. Centra líneas decorativas (=== ó ---)
    if (Pos('=', Texto) > 0) or (Pos('-', Texto) > 0) then
        X := (ANCHO_PANTALLA - Length(Texto)) div 2
    // 2. Alinear las opciones a la izquierda en la posición COLUMNA_INICIO
    else
        X := COLUMNA_INICIO;

    GoToXY(X, Y);
    WriteLn(Texto);
end;

procedure Pausar;
begin
    Writeln;
    GoToXY(COLUMNA_INICIO, WhereY);
    WriteLn('Presione una tecla para continuar...');
    ReadKey;
end;

// --- ESTRUCTURAS DE SUBMENÚS ---

procedure MenuEstadistica;
var
    Opcion: Byte;
    Volver: Boolean;
begin
    Volver := False;

    repeat
        ClrScr;
        CentrarEscribir('=====================================================');
        CentrarEscribir('          M E N Ú   E S T A D Í S T I C A ');
        CentrarEscribir('=====================================================');
        CentrarEscribir('1. Cantidad de capacitaciones entre fechas');
        CentrarEscribir('2. Porcentaje de capacitaciones por Área');
        CentrarEscribir('3. Opción a elección ***');
        CentrarEscribir('0. Volver al Menú Principal');
        CentrarEscribir('------------------------------------------');

        GoToXY(COLUMNA_INICIO, WhereY);
        Opcion := LeerEnteroRango('Ingrese su opción', 0, 3);

        Case Opcion of
            1: begin
                Writeln; GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Estadística: Cantidad entre fechas');
                Pausar;
            end;
            2: begin
                Writeln; GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Estadística: Porcentaje por Área');
                Pausar;
            end;
            3: begin
                Writeln; GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Estadística: Opción a elección');
                Pausar;
            end;
            0: Volver := True;
        end;
    until Volver;
end;

procedure MenuListados;
var
    Opcion: Byte;
    Volver: Boolean;
begin
    Volver := False;

    repeat
        ClrScr;
        CentrarEscribir('================================================================');
        CentrarEscribir('            M E N Ú   L I S T A D O S     ');
        CentrarEscribir('================================================================');
        CentrarEscribir('1. Por Área y Nombre de todas las Capacitaciones');
        CentrarEscribir('2. Capacitaciones de un alumno');
        CentrarEscribir('3. Alumnos aprobados de una capacitación');
        CentrarEscribir('4. Generar certificado de aprobación (capacitación/alumno)');
        CentrarEscribir('0. Volver al Menú Principal');
        CentrarEscribir('----------------------------------------------------------------');

        GoToXY(COLUMNA_INICIO, WhereY);
        Opcion := UValidacion.LeerEnteroRango('Ingrese su opción', 0, 4);

        Case Opcion of
            1: begin
                Writeln; GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Listado: Por Área y Nombre (Activas)');
                Pausar;
            end;
            2: begin
                Writeln; GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Listado: Capacitaciones de un Alumno');
                Pausar;
            end;
            3: begin
                Writeln; GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Listado: Alumnos aprobados por Capacitación');
                Pausar;
            end;
            4: begin
                Writeln; GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Listado: Generar Certificado');
                Pausar;
            end;
            0: Volver := True;
        end;
    until Volver;
end;

procedure MenuABMC_Capacitaciones;
var
    CodigoBuscado: Integer;
    CapacitacionEncontrada: Boolean;
    OpcionABMC: Byte;
    Volver: Boolean;
begin
    Volver := False;

    // --- PRIMER PASO: BÚSQUEDA Y LECTURA ---
    ClrScr;
    CentrarEscribir('--- GESTIÓN DE CAPACITACIONES (ABMC) ---');
    GoToXY(COLUMNA_INICIO, WhereY);

    CodigoBuscado := UValidacion.LeerEnteroRango('Ingrese el Código de Capacitación (1..9999)', 1, 9999);
    CapacitacionEncontrada := (CodigoBuscado <> 13); // Simulación de búsqueda

    repeat
        ClrScr;
        CentrarEscribir('===========================================================');
        CentrarEscribir('        M E N Ú   C A P A C I T A C I O N E S ');
        CentrarEscribir('===========================================================');

        if CapacitacionEncontrada then
        begin
            GoToXY(COLUMNA_INICIO, WhereY); Writeln('Capacitación con código ', CodigoBuscado, ' ENCONTRADA.');
            CentrarEscribir('1. Muestra datos (Consulta)');
            CentrarEscribir('2. Baja Lógica');
            CentrarEscribir('3. Modificación');
            CentrarEscribir('0. Volver');
            CentrarEscribir('------------------------------------------');

            GoToXY(COLUMNA_INICIO, WhereY);
            OpcionABMC := UValidacion.LeerEnteroRango('Ingrese su opción', 0, 3);

            Case OpcionABMC of
                1: begin GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Consulta de Capacitación'); Pausar; end;
                2: begin GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Baja Lógica de Capacitación'); Pausar; end;
                3: begin GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Modificación de Capacitación'); Pausar; end;
                0: Volver := True;
            end;
        end
        else
        begin
            GoToXY(COLUMNA_INICIO, WhereY); Writeln('Capacitación con código ', CodigoBuscado, ' NO encontrada.');
            CentrarEscribir('1. Alta de Capacitación');
            CentrarEscribir('0. Volver');
            CentrarEscribir('------------------------------------------');

            GoToXY(COLUMNA_INICIO, WhereY);
            OpcionABMC := UValidacion.LeerEnteroRango('Ingrese su opción', 0, 1);

            Case OpcionABMC of
                1: begin GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Alta de Capacitación'); Pausar; Volver := True; end;
                0: Volver := True;
            end;
        end;
    until Volver;
end;

procedure MenuABMC_Alumnos;
var
    CodigoCapacitacion, DNI_Buscado: Integer;
    AlumnoEncontrado: Boolean;
    OpcionABMC: Byte;
    Volver: Boolean;
begin
    Volver := False;

    // --- PRIMER PASO: BÚSQUEDA Y LECTURA ---
    ClrScr;
    CentrarEscribir('--- GESTIÓN DE ALUMNOS (ABMC) ---');

    GoToXY(COLUMNA_INICIO, WhereY);
    CodigoCapacitacion := UValidacion.LeerEnteroRango('Ingrese el Código de Capacitación', 1, 9999);
    GoToXY(COLUMNA_INICIO, WhereY);
    DNI_Buscado := UValidacion.LeerEnteroRango('Ingrese el DNI del Alumno', 1000000, 99999999);

    AlumnoEncontrado := (DNI_Buscado <> 444); // Simulación

    repeat
        ClrScr;
        CentrarEscribir('==========================================');
        CentrarEscribir('          M E N Ú   A L U M N O S         ');
        CentrarEscribir('==========================================');

        if AlumnoEncontrado then
        begin
            GoToXY(COLUMNA_INICIO, WhereY); Writeln('Alumno con DNI ', DNI_Buscado, ' ENCONTRADO en Capacitación ', CodigoCapacitacion, '.');
            CentrarEscribir('1. Muestra datos (Consulta)');
            CentrarEscribir('2. Baja Lógica');
            CentrarEscribir('3. Modificación');
            CentrarEscribir('0. Volver');
            CentrarEscribir('------------------------------------------');

            GoToXY(COLUMNA_INICIO, WhereY);
            OpcionABMC := UValidacion.LeerEnteroRango('Ingrese su opción', 0, 3);

            Case OpcionABMC of
                1: begin GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Consulta de Alumno'); Pausar; end;
                2: begin GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Baja Lógica de Alumno'); Pausar; end;
                3: begin GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Modificación de Alumno'); Pausar; end;
                0: Volver := True;
            end;
        end
        else
        begin
            GoToXY(COLUMNA_INICIO, WhereY); Writeln('Alumno con DNI ', DNI_Buscado, ' NO encontrado en Capacitación ', CodigoCapacitacion, '.');
            CentrarEscribir('1. Alta de Alumno');
            CentrarEscribir('0. Volver');
            CentrarEscribir('------------------------------------------');

            GoToXY(COLUMNA_INICIO, WhereY);
            OpcionABMC := UValidacion.LeerEnteroRango('Ingrese su opción', 0, 1);

            Case OpcionABMC of
                1: begin GoToXY(COLUMNA_INICIO, WhereY); Writeln('Ejecutando Alta de Alumno'); Pausar; Volver := True; end;
                0: Volver := True;
            end;
        end;
    until Volver;
end;

// --- PROCEDIMIENTO PRINCIPAL ---

procedure MenuPrincipal;
var
    Opcion: Byte;
    Salir: Boolean;
begin
    Salir := False;

    repeat
        ClrScr;

        CentrarEscribir('===========================================================');
        CentrarEscribir('    PROYECTO 1: GESTIÓN DE CAPACITACIONES ');
        CentrarEscribir('===========================================================');
        CentrarEscribir('1. Capacitaciones (ABMC)');
        CentrarEscribir('2. Alumnos (ABMC)');
        CentrarEscribir('3. Listados');
        CentrarEscribir('4. Estadística');
        CentrarEscribir('0. Finalizar programa/Salir');
        CentrarEscribir('------------------------------------------');

        GoToXY(COLUMNA_INICIO, WhereY);
        Opcion := UValidacion.LeerEnteroRango('Ingrese su opción', 0, 4);

        Case Opcion of
            1: MenuABMC_Capacitaciones;
            2: MenuABMC_Alumnos;
            3: MenuListados;
            4: MenuEstadistica;
            0: Salir := True;
        end;

    until Salir;

    GoToXY(COLUMNA_INICIO, WhereY);
    Writeln('Programa Finalizado. ¡Hasta pronto!');
end;

end.
