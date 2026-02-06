unit UValidacion;

{$codepage utf8}

interface
//
uses
  SysUtils;


// Lee y valida un entero dentro de un rango [min, max]
function LeerEnteroRango(mensaje: string; min, max: Integer): Integer;

// Lee y valida una cadena de texto, asegurando que no esté vacía Y que solo contenga letras y espacios
function LeerCadenaNoVacia(mensaje: string): string;

// Lee y valida una entrada de asistencia ('P' o 'A'). Retorna True si es 'P', False si es 'A'
function LeerAsistenciaValida(mensaje: string): Boolean;

// Función auxiliar: verifica que una cadena solo contenga letras y espacios
function EsSoloTexto(const cadena: string): Boolean;


implementation

function EsSoloTexto(const cadena: string): Boolean;
var
    i: Integer;
    caracter: Char;
    valido: Boolean;
begin
    valido := True;
    i := 1;

    while (i <= Length(cadena)) and valido do
    begin
        caracter := cadena[i];

        // la condición verifica si el caracter NO es letra (a-z o A-Z) NI espacio
        if not ( (caracter >= 'a') and (caracter <= 'z') ) and
           not ( (caracter >= 'A') and (caracter <= 'Z') ) and
           not (caracter = ' ') then
        begin
            valido := False; // encontró un número o caracter raro
        end;

        // si sigue siendo válido, avanza al siguiente caracter
        if valido then
          i := i + 1;
    end;

    EsSoloTexto := valido;
end;



function LeerEnteroRango(mensaje: string; min, max: Integer): Integer;
var
    entrada: string;
    valor: Integer;
    codigoError: Integer;
begin
    repeat
        Write(mensaje + ' (' + IntToStr(min) + ' a ' + IntToStr(max) + '): ');
        ReadLn(entrada);
        Val(entrada, valor, codigoError);

        if codigoError <> 0 then
            WriteLn('ERROR: La entrada no es un número entero. Intente de nuevo.')
        else if (valor < min) or (valor > max) then
            WriteLn('ERROR: El valor está fuera del rango permitido [' + IntToStr(min) + ', ' + IntToStr(max) + '].');

    until (codigoError = 0) and (valor >= min) and (valor <= max);

    LeerEnteroRango := valor;
end;



function LeerCadenaNoVacia(mensaje: string): string;
var
    cadena: string;
    valida: Boolean;
begin
    repeat
        Write(mensaje + ': ');
        ReadLn(cadena);

        // 1. Verificar que no esté vacía (ignorando espacios iniciales/finales)
        valida := Trim(cadena) <> '';
        if not valida then
            WriteLn('ERROR: El campo no puede estar vacío.');

        // 2. Verificar que solo contenga texto, solo si ya pasó la primera validación
        if valida and (not EsSoloTexto(cadena)) then
        begin
            WriteLn('ERROR: Solo se permiten letras y espacios en este campo.');
            valida := False;
        end;

    until valida;

    LeerCadenaNoVacia := Trim(cadena);
end;


function LeerAsistenciaValida(mensaje: string): Boolean;
var
    entrada: Char;
    valido: Boolean;
begin
    valido := False;
    repeat
        Write(mensaje + ' (P/A): ');
        ReadLn(entrada);

        entrada := UpCase(entrada);

        if (entrada = 'P') or (entrada = 'A') and ((length(entrada)=1)) then
            valido := True
        else
            WriteLn('ERROR: Ingrese P para Presente o A para Ausente.');

    until valido;


    if entrada = 'P' then
        LeerAsistenciaValida := True
    else
        LeerAsistenciaValida := False;
end;

end.
