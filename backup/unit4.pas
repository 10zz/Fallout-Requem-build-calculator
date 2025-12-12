unit Unit4;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

  { TForm4 }

  TForm4 = class(TForm)
    RadioGroup1: TRadioGroup;
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
  private

  public

  end;

var ImpSP: byte;
  SkilP:array[0..14] of byte;
  LiWImp, HeWImp, EnWImp, PunImp, CoWImp, ThWImp, FixImp: smallint;
  Form4: TForm4;

implementation

{$R *.lfm}

{ TForm4 }
uses unit2, unit1;

function RefreshImp1:boolean;
  var i: byte;
begin
for i:=0 to 6 do SkilP[i]:=0;
  LiwImp:=LiW; HewImp:=HeW; EnWImp:=EnW; PunImp:=Pun; CowImp:=CoW; ThWImp:=ThW; FixImp:=Fix;
  ImpSP:=0;
repeat begin
 if LiWImp<=100 then ImpSP+=1 else
 if (LiWImp>=101) and (LiWImp<=125) then ImpSP+=2 else
 if (LiWImp>=126) and (LiWImp<=150) then ImpSP+=3 else
 if (LiWImp>=151) and (LiWImp<=175) then ImpSP+=4 else
 if (LiWImp>=176) and (LiWImp<=199) then ImpSP+=5 else
 if (LiWImp>=200) and (LiWImp<=300) then ImpSP+=6;
 LiWImp+=1; end
until ImpSP>=119;
SkilP[0]:= LiwImp-LiW;
form4.RadioGroup1.Items.Strings[0]:='+'+Inttostr(SkilP[0])+'% к Лёгкому оружию, +3% к точности';
ImpSP:=0;
repeat begin
 if HeWImp<=100 then ImpSP+=1 else
 if (HeWImp>=101) and (HeWImp<=125) then ImpSP+=2 else
 if (HeWImp>=126) and (HeWImp<=150) then ImpSP+=3 else
 if (HeWImp>=151) and (HeWImp<=175) then ImpSP+=4 else
 if (HeWImp>=176) and (HeWImp<=199) then ImpSP+=5 else
 if (HeWImp>=200) and (HeWImp<=300) then ImpSP+=6;
 HeWImp+=1; end
until ImpSP>=119;
SkilP[1]:= HeWImp-HeW;
form4.RadioGroup1.Items.Strings[1]:='+'+Inttostr(SkilP[1])+'% к Тяжёлому оружию, +3% к точности';
ImpSP:=0;
repeat begin
 if EnWImp<=100 then ImpSP+=1 else
 if (EnWImp>=101) and (EnWImp<=125) then ImpSP+=2 else
 if (EnWImp>=126) and (EnWImp<=150) then ImpSP+=3 else
 if (EnWImp>=151) and (EnWImp<=175) then ImpSP+=4 else
 if (EnWImp>=176) and (EnWImp<=199) then ImpSP+=5 else
 if (EnWImp>=200) and (EnWImp<=300) then ImpSP+=6;
 EnWImp+=1; end
until ImpSP>=119;
SkilP[2]:= EnWImp-EnW;
form4.RadioGroup1.Items.Strings[2]:='+'+Inttostr(SkilP[2])+'% к Энергооружию, +3% к точности';
ImpSP:=0;
repeat begin
 if ThWImp<=100 then ImpSP+=1 else
 if (ThWImp>=101) and (ThWImp<=125) then ImpSP+=2 else
 if (ThWImp>=126) and (ThWImp<=150) then ImpSP+=3 else
 if (ThWImp>=151) and (ThWImp<=175) then ImpSP+=4 else
 if (ThWImp>=176) and (ThWImp<=199) then ImpSP+=5 else
 if (ThWImp>=200) and (ThWImp<=300) then ImpSP+=6;
 ThWImp+=1; end
until ImpSP>=119;
SkilP[3]:= ThWImp-ThW;
form4.RadioGroup1.Items.Strings[3]:='+'+Inttostr(SkilP[3])+'% к Метательному оружию, -2 сек. к выходу из боя';
ImpSP:=0;
repeat begin
 if FixImp<=100 then ImpSP+=1 else
 if (FixImp>=101) and (FixImp<=125) then ImpSP+=2 else
 if (FixImp>=126) and (FixImp<=150) then ImpSP+=3 else
 if (FixImp>=151) and (FixImp<=175) then ImpSP+=4 else
 if (FixImp>=176) and (FixImp<=199) then ImpSP+=5 else
 if (FixImp>=200) and (FixImp<=300) then ImpSP+=6;
 FixImp+=1; end
until ImpSP>=99;
SkilP[4]:= FixImp-Fix;
form4.RadioGroup1.Items.Strings[4]:='+'+Inttostr(SkilP[4])+'% к Ремонту, +3% к точности';
ImpSP:=0;
repeat begin
 if PunImp<=100 then ImpSP+=1 else
 if (PunImp>=101) and (PunImp<=125) then ImpSP+=2 else
 if (PunImp>=126) and (PunImp<=150) then ImpSP+=3 else
 if (PunImp>=151) and (PunImp<=175) then ImpSP+=4 else
 if (PunImp>=176) and (PunImp<=199) then ImpSP+=5 else
 if (PunImp>=200) and (PunImp<=300) then ImpSP+=6;
 PunImp+=1; end
until ImpSP>=99;
SkilP[5]:= PunImp-Pun;
ImpSP:=0;
repeat begin
 if CoWImp<=100 then ImpSP+=1 else
 if (CoWImp>=101) and (CoWImp<=125) then ImpSP+=2 else
 if (CoWImp>=126) and (CoWImp<=150) then ImpSP+=3 else
 if (CoWImp>=151) and (CoWImp<=175) then ImpSP+=4 else
 if (CoWImp>=176) and (CoWImp<=199) then ImpSP+=5 else
 if (CoWImp>=200) and (CoWImp<=300) then ImpSP+=6;
 CoWImp+=1; end
until ImpSP>=99;
SkilP[6]:= CoWImp-CoW;
form4.RadioGroup1.Items.Strings[5]:='+'+Inttostr(SkilP[5])+'% к Рукопашке, +'+inttostr(SkilP[6])+'% к Холодному оружию, +3% к точности';
end;

procedure TForm4.RadioGroup1Click(Sender: TObject);
begin
  case RadioGroup1.ItemIndex of
  0:LiW+=SkilP[0];
  1:HeW+=SkilP[1];
  2:EnW+=SkilP[2];
  3:ThW+=SkilP[3];
  4:Fix+=SkilP[4];
  5:begin Pun+=SkilP[5]; CoW+=SkilP[6]; end;
  6:begin form2.CheckGroup1.Checked[15]:=false; Que[15]:=false; end;
  end;
  form4.Hide;
  form2.Enabled:=true;
  form2.SetFocus;
end;

procedure TForm4.FormShow(Sender: TObject);
begin
Radiogroup1.ItemIndex:=-1;
RefreshImp1;
end;

procedure TForm4.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  form2.Enabled:=true;
  form2.SetFocus;
  form2.CheckGroup1.Checked[15]:=false;
  Que[15]:=false;
end;

end.

