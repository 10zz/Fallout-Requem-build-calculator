unit Unit6;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls;

type

  { TForm5 }

  TForm5 = class(TForm)
    RadioGroup1: TRadioGroup;
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
  private

  public

  end;

var MedImp, DocImp: smallint;
  Form5: TForm5;

implementation

{$R *.lfm}

{ TForm5 }

uses unit1,unit2,unit4;

function RefreshImp2:boolean;
label a,b,c;
var i: byte;
begin
for i:=7 to 9 do SkilP[i]:=0;
MedImp:=Med; DocImp:=Doc;
ImpSP:=0;
if MedImp=300 then goto a;
repeat begin
 if MedImp<=100 then ImpSP+=1 else
 if (MedImp>=101) and (MedImp<=125) then ImpSP+=2 else
 if (MedImp>=126) and (MedImp<=150) then ImpSP+=3 else
 if (MedImp>=151) and (MedImp<=175) then ImpSP+=4 else
 if (MedImp>=176) and (MedImp<=199) then ImpSP+=5 else
 if (MedImp>=200) and (MedImp<300) then ImpSP+=6 else
 if MedImp=300 then break;
 MedImp+=1; end
until ImpSP>=120;
a:SkilP[7]:= MedImp-Med;
form5.RadioGroup1.Items.Strings[0]:='+'+Inttostr(SkilP[7])+'% к Санитару, +40 ОЗ при исцелении союзника';
ImpSP:=0;
if DocImp=300 then goto b;
repeat begin
 if DocImp<=100 then ImpSP+=1 else
 if (DocImp>=101) and (DocImp<=125) then ImpSP+=2 else
 if (DocImp>=126) and (DocImp<=150) then ImpSP+=3 else
 if (DocImp>=151) and (DocImp<=175) then ImpSP+=4 else
 if (DocImp>=176) and (DocImp<=199) then ImpSP+=5 else
 if (DocImp>=200) and (DocImp<300) then ImpSP+=6 else
 if DocImp=300 then break;
 DocImp+=1; end
until ImpSP>=80;
b:SkilP[8]:= DocImp-Doc;
form5.RadioGroup1.Items.Strings[2]:='+'+Inttostr(SkilP[8])+'% к Доктору, +10 ОЗ, +5 к Уровню лечения';
form5.RadioGroup1.Items.Strings[3]:='+'+Inttostr(SkilP[8])+'% к Доктору, -2 сек КД Санитара, иммунитет к Кровотечению';
MedImp:=Med; ImpSP:=0;
if MedImp=300 then goto c;
repeat begin
 if MedImp<=100 then ImpSP+=1 else
 if (MedImp>=101) and (MedImp<=125) then ImpSP+=2 else
 if (MedImp>=126) and (MedImp<=150) then ImpSP+=3 else
 if (MedImp>=151) and (MedImp<=175) then ImpSP+=4 else
 if (MedImp>=176) and (MedImp<=199) then ImpSP+=5 else
 if (MedImp>=200) and (MedImp<300) then ImpSP+=6;
 if MedImp=300 then break;
 MedImp+=1; end
until ImpSP>=80;
c:SkilP[9]:= MedImp-Med;
form5.RadioGroup1.Items.Strings[4]:='+'+Inttostr(SkilP[9])+'% к Санитару, +25 ОЗ при лечении Санитаром';
form5.RadioGroup1.Items.Strings[5]:='+'+Inttostr(SkilP[8])+'% к Доктору, +15 ОЗ';
end;

procedure TForm5.FormShow(Sender: TObject);
begin
 RadioGroup1.ItemIndex:=-1;
 RefreshImp2;
end;

procedure TForm5.RadioGroup1Click(Sender: TObject);
begin
  case RadioGroup1.ItemIndex of
  0:Med+=SkilP[7];
  1:begin Dod+=3; AC+=5; end;
  2:begin Doc+=SkilP[8]; HP+=10; HL+=5; end;
  3:Doc+=SkilP[8];
  4:Med+=SkilP[9];
  5:begin Doc+=SkilP[8]; HP+=15; end;
  6:begin form2.CheckGroup1.Checked[16]:=false; Que[16]:=false; end;
  end;
  form5.Hide;
  form2.Enabled:=true;
  form2.SetFocus;
end;

procedure TForm5.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  form2.Enabled:=true;
  form2.SetFocus;
  form2.CheckGroup1.Checked[16]:=false;
  Que[16]:=false;
end;

end.

