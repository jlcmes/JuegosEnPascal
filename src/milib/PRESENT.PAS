{***************************************************************************
  PRESENT.PAS - Pantalla de presentación de TANKEDL2.PAS (Rompe-Tanketes)

  SUSTITUTO de la unidad PRESENT original (perdida). Del programa solo se
  deduce que existía un procedimiento Circulo, sin parámetros, que se
  ejecutaba antes de pasar a modo texto. El dibujo es una invención: se
  puede cambiar libremente sin tocar TANKEDL2.PAS.

  Necesita EGAVGA.BGI en el directorio actual. Si no se puede entrar en modo
  gráfico, se omite la presentación y el juego continúa.

  Compilador: Turbo Pascal 7.0 (modo real). Codificación: CP850.
 ***************************************************************************}
unit Present;

interface

{ Dibuja círculos concéntricos de colores con el título del juego. Termina al
  pulsar una tecla o al cabo de unos segundos, y vuelve a modo texto. }
procedure Circulo;

implementation

uses Crt, Graph, Lib;

const
  TITULO      = 'ROMPE-TANKETES';
  PASO_RADIO  = 4;      { Píxeles entre un círculo y el siguiente }
  PAUSA_MS    = 15;     { Espera entre círculos }
  VUELTAS     = 5;      { Veces que se repite la animación }

{ Escribe el título centrado sobre un recuadro negro. }
procedure DibujaTitulo;
var
  CentroX, CentroY, MedioAncho, MedioAlto : Integer;
begin
  CentroX := GetMaxX div 2;
  CentroY := GetMaxY div 2;
  SetTextStyle(DefaultFont, HorizDir, 4);
  SetTextJustify(CenterText, CenterText);
  MedioAncho := TextWidth(TITULO) div 2 + 15;
  MedioAlto  := TextHeight(TITULO) div 2 + 15;
  SetFillStyle(SolidFill, Black);
  Bar(CentroX - MedioAncho, CentroY - MedioAlto,
      CentroX + MedioAncho, CentroY + MedioAlto);
  SetColor(White);
  Rectangle(CentroX - MedioAncho, CentroY - MedioAlto,
            CentroX + MedioAncho, CentroY + MedioAlto);
  OutTextXY(CentroX, CentroY, TITULO);
end;

procedure Circulo;
var
  Tarjeta, Modo   : Integer;
  Vuelta, Radio   : Integer;
  RadioMaximo     : Integer;
  Descartada      : Char;
begin
  Tarjeta := Detect;
  InitGraph(Tarjeta, Modo, '');
  if GraphResult <> grOk then Exit;

  RadioMaximo := GetMaxY div 2;
  Vuelta := 0;
  while (Vuelta < VUELTAS) and not KeyPressed do
  begin
    Radio := PASO_RADIO;
    while (Radio <= RadioMaximo) and not KeyPressed do
    begin
      { El color depende de la vuelta para que los anillos parezcan moverse.
        Se evita el 0 (negro), que no se vería. }
      SetColor((Radio div PASO_RADIO + Vuelta) mod GetMaxColor + 1);
      Circle(GetMaxX div 2, GetMaxY div 2, Radio);
      if Radio mod (PASO_RADIO * 10) = 0 then DibujaTitulo;
      Delay(PAUSA_MS);
      Inc(Radio, PASO_RADIO);
    end;
    Inc(Vuelta);
  end;

  { La tecla que salta la presentación no debe llegar al menú del juego. }
  while KeyPressed do Descartada := ScanT;
  CloseGraph;
end;

end.
