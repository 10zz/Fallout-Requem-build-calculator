unit Unit7;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls;

type

  { TForm6 }

  TForm6 = class(TForm)
    RadioGroup1: TRadioGroup;
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
  private

  public

  end;

var TrapImp, SneImp, ChaImp, ThinImp, AtlImp, BreImp: smallint;
  Form6: TForm6;

implementation

{$R *.lfm}

{ TForm6 }

uses unit2, unit4, unit1, unit3;

function RefreshImp3:boolean;
var i: byte;
begin
  for i:=10 to 14 do SkilP[i]:=0;
  TrapImp:=Trap; SneImp:=Sne; ChaImp:=Cha; ThinImp:=Thin; AtlImp:=Atl;
  ImpSP:=0;
  repeat begin
   if TrapImp<=100 then ImpSP+=1 else
   if (TrapImp>=101) and (TrapImp<=125) then ImpSP+=2 else
   if (TrapImp>=126) and (TrapImp<=150) then ImpSP+=3 else
   if (TrapImp>=151) and (TrapImp<=175) then ImpSP+=4 else
   if (TrapImp>=176) and (TrapImp<=199) then ImpSP+=5 else
   if (TrapImp>=200) and (TrapImp<=300) then ImpSP+=6;
   TrapImp+=1; end
  until ImpSP>=60;
  SkilP[10]:= TrapImp-Trap;
  ImpSP:=0;
  repeat begin
   if SneImp<=100 then ImpSP+=1 else
   if (SneImp>=101) and (SneImp<=125) then ImpSP+=2 else
   if (SneImp>=126) and (SneImp<=150) then ImpSP+=3 else
   if (SneImp>=151) and (SneImp<=175) then ImpSP+=4 else
   if (SneImp>=176) and (SneImp<=199) then ImpSP+=5 else
   if (SneImp>=200) and (SneImp<=300) then ImpSP+=6;
   SneImp+=1; end
  until ImpSP>=50;
  SkilP[11]:= SneImp-Sne;
  form6.RadioGroup1.Items.Strings[2]:='+'+Inttostr(SkilP[10])+'% к Ловушкам, +'+inttostr(SkilP[11])+'% к Скрытности';
  ImpSP:=0;
  repeat begin
 if ChaImp<=100 then ImpSP+=1 else
 if (ChaImp>=101) and (ChaImp<=125) then ImpSP+=2 else
 if (ChaImp>=126) and (ChaImp<=150) then ImpSP+=3 else
 if (ChaImp>=151) and (ChaImp<=175) then ImpSP+=4 else
 if (ChaImp>=176) and (ChaImp<=199) then ImpSP+=5 else
 if (ChaImp>=200) and (ChaImp<=300) then ImpSP+=6;
 ChaImp+=1; end
until ImpSP>=60;
SkilP[12]:= ChaImp-Cha;
form6.RadioGroup1.Items.Strings[3]:='+'+Inttostr(SkilP[12])+'% к Красноречию, перк Репликант';
ImpSP:=0;
repeat begin
if ThinImp<=100 then ImpSP+=1 else
if (ThinImp>=101) and (ThinImp<=125) then ImpSP+=2 else
if (ThinImp>=126) and (ThinImp<=150) then ImpSP+=3 else
if (ThinImp>=151) and (ThinImp<=175) then ImpSP+=4 else
if (ThinImp>=176) and (ThinImp<=199) then ImpSP+=5 else
if (ThinImp>=200) and (ThinImp<=300) then ImpSP+=6;
ThinImp+=1; end
until ImpSP>=60;
SkilP[13]:= ThinImp-Thin;
form6.RadioGroup1.Items.Strings[4]:='+'+Inttostr(SkilP[13])+'% к Воровству и Взлому, видны ОЗ противника';
ImpSP:=0;
repeat begin
if AtlImp<=100 then ImpSP+=1 else
if (AtlImp>=101) and (AtlImp<=125) then ImpSP+=2 else
if (AtlImp>=126) and (AtlImp<=150) then ImpSP+=3 else
if (AtlImp>=151) and (AtlImp<=175) then ImpSP+=4 else
if (AtlImp>=176) and (AtlImp<=199) then ImpSP+=5 else
if (AtlImp>=200) and (AtlImp<=300) then ImpSP+=6;
AtlImp+=1; end
until ImpSP>=60;
SkilP[14]:= AtlImp-Atl;
form6.RadioGroup1.Items.Strings[5]:='+'+Inttostr(SkilP[14])+'% к Атлетизму';
end;

procedure TForm6.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  form2.Enabled:=true;
  form2.SetFocus;
  form2.CheckGroup1.Checked[17]:=false;
  Que[17]:=false;
end;

procedure TForm6.FormShow(Sender: TObject);
begin
  Radiogroup1.ItemIndex:=-1;
  RefreshImp3;
end;

procedure TForm6.RadioGroup1Click(Sender: TObject);
begin
case RadioGroup1.ItemIndex of
  0:LC+=100;
//1:
  2:begin Trap+=SkilP[10]; Sne+=SkilP[11]; end;
  3:begin Cha+=SkilP[12]; Perks[104]:=true; form2.PerkCapt; end;
  4:begin Thin+=SkilP[13]; Bre+=SkilP[13] end; //
  5:Atl+=SkilP[14];
  6:begin form2.CheckGroup1.Checked[17]:=false; Que[17]:=false; end;
end;
  form6.Hide;
  form2.Enabled:=true;
  form2.SetFocus;
end;

end.

