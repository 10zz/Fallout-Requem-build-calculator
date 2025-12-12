unit Unit5;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TForm8 }

  TForm8 = class(TForm)
    Button1: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox5: TGroupBox;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    Label78: TLabel;
    Label79: TLabel;
    Label8: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label84: TLabel;
    Label85: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    Label89: TLabel;
    Label9: TLabel;
    Label90: TLabel;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    Label94: TLabel;
    Label95: TLabel;
    Label96: TLabel;
    Label97: TLabel;
    Label98: TLabel;
    Label99: TLabel;
    Memo1: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private

  public

  end;

var
  Form8: TForm8;

implementation

{$R *.lfm}

{ TForm8 }

uses unit1, unit2;

procedure TForm8.Button1Click(Sender: TObject);
begin
form8.Hide;
form2.Enabled:=true;
form2.SetFocus;
end;



function FinalRefresh:boolean;
begin
  form8.label1.Caption:='УР '+inttostr(LV);
  Form8.label30.Caption:=inttostr(LiW)+'%'; // Вывод навыков
  Form8.label31.Caption:=inttostr(HeW)+'%';
  Form8.label32.Caption:=inttostr(EnW)+'%';
  Form8.label33.Caption:=inttostr(Pun)+'%';
  Form8.label34.Caption:=inttostr(CoW)+'%';
  Form8.label35.Caption:=inttostr(ThW)+'%';
  Form8.label36.Caption:=inttostr(Med)+'%';
  Form8.label37.Caption:=inttostr(Doc)+'%';
  Form8.label38.Caption:=inttostr(Sne)+'%';
  Form8.label39.Caption:=inttostr(Bre)+'%';
  Form8.label75.Caption:=inttostr(Thin)+'%';
  Form8.label76.Caption:=inttostr(Trap)+'%';
  Form8.label77.Caption:=inttostr(Sci)+'%';
  Form8.label78.Caption:=inttostr(Fix)+'%';
  Form8.label79.Caption:=inttostr(Cha)+'%';
  Form8.label80.Caption:=inttostr(Tra)+'%';
  Form8.label81.Caption:=inttostr(Atl)+'%';
  Form8.label47.Caption:=inttostr(Str)+'%';
  Form8.label26.Caption:=inttostr(HP); // Блок с хп и прочим
  Form8.label49.Caption:=inttostr(Trunc(Dod))+'%';
  Form8.label50.Caption:=inttostr(AnCr)+'%';
  Form8.label51.Caption:=inttostr(NoFu);
  Form8.label52.Caption:=inttostr(LaFu);
  Form8.label53.Caption:=inttostr(FiFu);
  Form8.label54.Caption:=inttostr(PlFu);
  Form8.label55.Caption:=inttostr(ExFu);
  Form8.label56.Caption:=inttostr(ElFu);
  Form8.label58.Caption:=inttostr(NoPr)+'%';
  Form8.label59.Caption:=inttostr(LaPr)+'%';
  Form8.label60.Caption:=inttostr(FiPr)+'%';
  Form8.label61.Caption:=inttostr(PlPr)+'%';
  Form8.label62.Caption:=inttostr(ExPr)+'%';
  Form8.label63.Caption:=inttostr(ElPr)+'%';
  Form8.label74.Caption:=inttostr(AC); // Блок с ОД и прочим
  Form8.label73.Caption:=inttostr(Trunc(MP));
  Form8.label72.Caption:=inttostr(Round(LC));
  Form8.label71.Caption:=inttostr(HD);
  Form8.label70.Caption:=inttostr(SR);
  Form8.label69.Caption:=floattostr(RP);
  Form8.label68.Caption:=floattostr(RR);
  Form8.label67.Caption:=inttostr(PH);
  Form8.label65.Caption:=inttostr(Trunc(HL));
  Form8.label66.Caption:=inttostr(CC)+'%';
  Form8.Edit1.text:=inttostr(ST); // Основные характеристики
  Form8.Edit2.text:=inttostr(PR);
  Form8.Edit3.text:=inttostr(EN);
  Form8.Edit4.text:=inttostr(CH);
  Form8.Edit5.text:=inttostr(IL);
  Form8.Edit6.text:=inttostr(DX);
  Form8.Edit7.text:=inttostr(LU);
  Form8.Memo1.Text:=form2.Memo3.Text;
end;

procedure TForm8.FormShow(Sender: TObject);
begin
  FinalRefresh;
end;

end.

