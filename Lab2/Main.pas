unit Main;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Gestures,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Colors, FMX.Layouts;

type
  TForm1 = class(TForm)
    GestureManager1: TGestureManager;
    TrackBar1: TTrackBar;
    Layout1: TLayout;
    ColorPicker1: TColorPicker;
    procedure FormCreate(Sender: TObject);
    procedure FormPaint(Sender: TObject; Canvas: TCanvas; const ARect: TRectF);
    procedure FormGesture(Sender: TObject; const EventInfo: TGestureEventInfo;
      var Handled: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char;
      Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
      Shift: TShiftState);
    procedure TrackBar1Change(Sender: TObject);
    procedure ColorPicker1Click(Sender: TObject);
  private
    { Private declarations }
    FLineColor : TAlphaColor;
    FlineType : TStrokeDash;
    FThickness : Integer;
    FOpacity : Single;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.fmx}

procedure TForm1.ColorPicker1Click(Sender: TObject);
begin
  FLineColor := ColorPicker1.Color;
  Form1.Invalidate;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Form1.Fill.Kind := TBrushKind.Solid;
  Form1.Fill.Color := TAlphaColors.Aqua;
  FLineColor := TAlphaColors.Aliceblue;
  FLineType := TStrokeDash.Solid;
  FThickness := 10;
  FOpacity := 1;
end;

procedure TForm1.FormGesture(Sender: TObject;
  const EventInfo: TGestureEventInfo; var Handled: Boolean);
begin
case EventInfo.GestureID of
  sgiLeft:
  begin
    FLineColor := TAlphaColors.Blue;
    Form1.Invalidate;
  end;
  sgiRight:
  begin
    FLineColor := TAlphaColors.Green;
    Form1.Invalidate;
  end;
  sgiUp:
  begin
    FLineColor := TAlphaColors.Black;
    Form1.Invalidate;
  end;
  sgiDown:
  begin
    FLineColor := TAlphaColors.Yellow;
    Form1.Invalidate;
  end;
  sgiCircle:
  begin
    FLineType := TStrokeDash.Dash;
    Form1.Invalidate;
  end;
  sgiCheck:
  begin
    FLineType := TStrokeDash.Solid;
    Form1.Invalidate;
  end;
end;
end;

procedure TForm1.FormKeyDown(Sender: TObject; var Key: Word; var KeyChar: Char;
  Shift: TShiftState);
begin
{$IFDEF MSWINDOWS}
case Key of
  vkUp:
  begin
    FThickness := 10;
    Form1.Invalidate;
  end;
  vkDown:
  begin
    FThickness := 4;
    Form1.Invalidate;
  end;
  vkLeft:
  begin
    Layout1.Visible := not Layout1.Visible;
  end;
end;
{$ENDIF}
{$IFDEF ANDROID}
case Key of
  vkVolumeUp:
  begin
    FThickness := 10;
    Form1.Invalidate;
  end;
  vkVolumeDown:
  begin
    FThickness := 4;
    Form1.Invalidate;
  end;
end;
{$ENDIF}
end;

procedure TForm1.FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
  Shift: TShiftState);
begin
{$IFDEF MSWINDOWS}
case Key of
  vkUp:
  begin
    Key := 0;
  end;
  vkDown:
  begin
    Key := 0;
  end;
end;
{$ENDIF}
{$IFDEF ANDROID}
case Key of
  vkVolumeUp:
  begin
    Key := 0;
  end;
  vkVolumeDown:
  begin
    Key := 0;
  end;
end;
{$ENDIF}
end;

procedure TForm1.FormPaint(Sender: TObject; Canvas: TCanvas;
  const ARect: TRectF);
var p1, p2, p3 : TPointF;
begin

  p1 := TPointF.Create(0, Form1.ClientHeight);
  p2.X := Form1.ClientWidth div 2;
  p2.Y := 0;
  p3 := TPointF.Create(Form1.ClientWidth, Form1.ClientHeight);

  with Form1.Canvas do
  begin
    BeginScene();
    Stroke.Color := FLineColor;
    Stroke.Thickness := FThickness;
    Stroke.Dash := FLineType;
    DrawLine(p1, p2, FOpacity);
    DrawLine(p2, p3, FOpacity);
    EndScene;
  end;
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin
  FOpacity := TrackBar1.Value;
  Form1.Invalidate;
end;

end.
