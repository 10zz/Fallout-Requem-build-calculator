unit Unit8;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, Grids, StdCtrls;

type

  { TForm7 }

  TForm7 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Memo1: TMemo;
    StringGrid1: TStringGrid;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure StringGrid1ButtonClick(Sender: TObject; aCol, aRow: Integer);
  private

  public

  end;

var Medal, MedSP, MedLC, MedHP, MedAC: byte;
  ManySP: boolean;
  Form7: TForm7;

implementation

{$R *.lfm}

{ TForm7 }

uses unit1, unit2;

function MedalRefresh:boolean;
var i:byte;
begin
form7.StringGrid1.RowCount:=5;
for i:=0 to form7.StringGrid1.RowCount-1 do begin
form7.StringGrid1.Rows[i].Clear;
form7.StringGrid1.RowHeights[i]:=26; end;
if Medal>=3 then begin
form7.Stringgrid1.Cells[0,0]:='1 очко распределения';
form7.StringGrid1.Cells[1,0]:='3 медали';
end;
if Medal>=5 then begin
form7.StringGrid1.Cells[0,1]:='+15 кг к Грузоподъёмности';
form7.StringGrid1.Cells[1,1]:='5 медали';
end;
if (Medal>=7) and (HP<600) then begin
form7.StringGrid1.Cells[0,2]:='+1 ОЗ (Не больше 600 ОЗ)';
form7.StringGrid1.Cells[1,2]:='7 медали';
end;
if (Medal>=25) and (AC<25) then begin
form7.StringGrid1.Cells[0,3]:='+1 класса брони (Не более 25)';
form7.StringGrid1.Cells[1,3]:='25 медалей';
end;
if (Medal>=CH*10) and (not(ManySP)) then begin
form7.StringGrid1.Cells[0,4]:=inttostr(60+CH*10)+' очков распределения';
form7.StringGrid1.Cells[1,4]:=inttostr(60+CH*10)+' медалей';
end;

for i:=form7.StringGrid1.RowCount-1 downto 0 do
if form7.stringgrid1.Cells[0,i]='' then form7.stringgrid1.DeleteRow(i);

form7.Label1.Caption:='Медалей: '+inttostr(Medal);
end;

procedure TForm7.StringGrid1ButtonClick(Sender: TObject; aCol, aRow: Integer);
var s: string;
begin
s:= stringgrid1.Cells[ACol,Arow];
if s='1 очко распределения' then begin MedSP+=1; Medal-=3; Memo1.Lines.Strings[0]:='+ Очков Распределения: '+inttostr(MedSP); end;
if s='+15 кг к Грузоподъёмности' then begin MedLC+=15; Medal-=5; Memo1.Lines.Strings[2]:='+ Грузополъёмности: '+inttostr(MedLC); end;
if s='+1 ОЗ (Не больше 600 ОЗ)' then begin MedHP+=1; Medal-=7; Memo1.Lines.Strings[1]:='+ Очков Здоровья: '+inttostr(MedHP); end;
if s='+1 класса брони (Не более 25)' then begin MedAC+=1; Medal-=25; Memo1.Lines.Strings[3]:='+ Класса Брони: '+inttostr(MedAC); end;
if s=(inttostr(60+CH*10)+' очков распределения') then begin MedSP+=60+CH*10; Medal-=60+CH*10; ManySP:=true; Memo1.Lines.Strings[0]:='+ Очков Распределения: '+inttostr(MedSP); end;
MedalRefresh;
end;

procedure TForm7.FormShow(Sender: TObject);
begin
  Medal:=196;
  MedalRefresh;
end;

procedure TForm7.Button1Click(Sender: TObject);
begin
TSP+=MedSP;
LC+=MedLC;
HP+=MedHP;
AC+=MedAC;
form2.Enabled:=true;;
form2.Show;
Form2.SetFocus;
form7.Hide;
end;

procedure TForm7.Button2Click(Sender: TObject);
var i:byte;
begin
form2.Enabled:=true;
form2.SetFocus;
form7.Hide;
Que[22]:=false;
form2.CheckGroup1.Checked[22]:=false;
for i:=0 to 4 do memo1.lines.Strings[i]:=''; Medal:=196; MedSP:=0; MedLC:=0; MedHP:=0; MedAC:=0; ManySP:=false;
end;

procedure TForm7.FormClose(Sender: TObject; var CloseAction: TCloseAction);
var i:byte;
begin
form2.Enabled:=true;
form2.SetFocus;
Que[22]:=false;
form2.CheckGroup1.Checked[22]:=false;
for i:=0 to 4 do memo1.lines.Strings[i]:=''; Medal:=196; MedSP:=0; MedLC:=0; MedHP:=0; MedAC:=0; ManySP:=false;
end;

end.

