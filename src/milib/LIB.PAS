{***************************************************************************
  LIB.PAS - Lectura de teclado para los programas de Samples

  Recreación de la unidad LIB original (perdida), deducida del uso que hacen
  de ella TRIBIAL.PAS, TRIBIAL2.PAS y TANKEDL2.PAS.

  Compilador: Turbo Pascal 7.0 (modo real). Codificación: CP850.
 ***************************************************************************}
unit Lib;

interface

const
  ESCAPE = #27;   { Código ASCII de la tecla Esc }

{ Espera a que se pulse una tecla y devuelve su carácter, sin escribirlo en
  pantalla. Para no bloquear el programa, consultar antes KeyPressed (Crt).

  Las teclas especiales (flechas, F1..F10, Alt+letra...) devuelven #0. }
function ScanT : Char;

implementation

uses Crt;

function ScanT : Char;
var
  Tecla, Descartada : Char;
begin
  Tecla := ReadKey;
  { Crt entrega las teclas especiales en dos lecturas: #0 y un código. Hay
    que consumir el código: si quedara pendiente, la lectura siguiente podría
    confundirlo con un carácter normal (Alt+B, por ejemplo, daría un '0'). }
  if Tecla = #0 then Descartada := ReadKey;
  ScanT := Tecla;
end;

end.
