unit Unit2;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,
  Menus, ActnList, ComCtrls, MaskEdit;

type

  { TForm2 }

  TForm2 = class(TForm)
    Button1: TButton;
    Button10: TButton;
    Button11: TButton;
    Button12: TButton;
    Button13: TButton;
    Button14: TButton;
    Button15: TButton;
    Button16: TButton;
    Button17: TButton;
    Button18: TButton;
    Button19: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    Button9: TButton;
    CheckGroup1: TCheckGroup;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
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
    Label2: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label3: TLabel;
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
    Label4: TLabel;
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
    Label5: TLabel;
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
    Label6: TLabel;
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
    Label7: TLabel;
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
    BonusMemo: TMemo;
    Memo2: TMemo;
    Memo3: TMemo;
    UpDown1: TUpDown;
    UpDown10: TUpDown;
    UpDown11: TUpDown;
    UpDown12: TUpDown;
    UpDown13: TUpDown;
    UpDown14: TUpDown;
    UpDown15: TUpDown;
    UpDown16: TUpDown;
    UpDown17: TUpDown;
    UpDown18: TUpDown;
    UpDown2: TUpDown;
    UpDown3: TUpDown;
    UpDown4: TUpDown;
    UpDown5: TUpDown;
    UpDown6: TUpDown;
    UpDown7: TUpDown;
    UpDown8: TUpDown;
    UpDown9: TUpDown;
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
    procedure Button16Click(Sender: TObject);
    procedure Button17Click(Sender: TObject);
    procedure Button18Click(Sender: TObject);
    procedure Button19Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure CheckGroup1ItemClick(Sender: TObject; Index: integer);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure UpDown10Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown11Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown12Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown13Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown14Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown15Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown16Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown17Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown18Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown1Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown2Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown3Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown4Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown5Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown6Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown7Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown8Click(Sender: TObject; Button: TUDBtnType);
    procedure UpDown9Click(Sender: TObject; Button: TUDBtnType);
    procedure PerkCapt;
  private

  public

  end;

var LV, PeK, LVk, LVs: byte; // Уровень, Коэффициент взятия перков, Счётчик изменения уровня
  TSP, SPk: word; // Скиллпоинты, Счётчик изменения скиллпоинтов
  PeP: boolean; // Можно ли брать перк
  BreB, LiWB, MedB, SciB, FixB, StrB, EnWB, TraB, ChaB, ThinB: single;
  Form2: TForm2;
  LiWHis:array[1..99] of smallint; // История изменения навыков и характеристик
  HeWHis:array[1..99] of smallint;
  EnWHis:array[1..99] of smallint;
  PunHis:array[1..99] of smallint;
  CoWHis:array[1..99] of smallint;
  ThWHis:array[1..99] of smallint;
  MedHis:array[1..99] of smallint;
  DocHis:array[1..99] of smallint;
  SneHis:array[1..99] of smallint;
  BreHis:array[1..99] of smallint;
  ThinHis:array[1..99] of smallint;
  TrapHis:array[1..99] of smallint;
  SciHis:array[1..99] of smallint;
  FixHis:array[1..99] of smallint;
  ChaHis:array[1..99] of smallint;
  TraHis:array[1..99] of smallint;
  AtlHis:array[1..99] of smallint;
  StrHis:array[1..99] of smallint;
  TSPHis:array[1..99] of smallint;
HPHis:array[1..99] of smallint;
DodHis:array[1..99] of single;
AnCrHis:array[1..99] of byte;
NoFuHis:array[1..99] of byte;
LaFuHis:array[1..99] of byte;
FiFuHis:array[1..99] of byte;
PlFuHis:array[1..99] of byte;
ExFuHis:array[1..99] of byte;
ElFuHis:array[1..99] of byte;
NoPrHis:array[1..99] of byte;
LaPrHis:array[1..99] of byte;
FiPrHis:array[1..99] of byte;
PlPrHis:array[1..99] of byte;
ExPrHis:array[1..99] of byte;
ElPrHis:array[1..99] of byte;
ACHis:array[1..99] of byte;
LCHis:array[1..99] of single;
MPHis:array[1..99] of single;
PHHis:array[1..99] of byte;
HDHis:array[1..99] of byte;
SRHis:array[1..99] of byte;
RPHis:array[1..99] of single;
RRHis:array[1..99] of single;
HLHis:array[1..99] of single;
CCHis:array[1..99] of byte;
STHis:array[1..99] of byte;
PRHis:array[1..99] of byte;
ENHis:array[1..99] of byte;
CHHis:array[1..99] of byte;
ILHis:array[1..99] of byte;
DXHis:array[1..99] of byte;
LUHis:array[1..99] of byte;
SPHis:array[1..99] of byte;
  Que:array[0..30] of boolean; // Квесты
    PCa: array[0..160] of byte;
    BookHis: array[0..99,0..6] of byte;
    Book: array[0..6] of byte;
    PerkMemoHis: array[0..99] of string;
    liw1, hew1, enw1, pun1, cow1, thw1, med1, doc1, sne1, bre1, thin1, trap1, sci1, fix1, cha1, tra1, atl1, str1:boolean;
implementation

{$R *.lfm}

{ TForm2 }

uses unit1, unit3, unit4, Unit5, unit6, unit7, unit8;

procedure TForm2.FormShow(Sender: TObject); // Начальные значения формы
begin
memo3.Lines.Add('-Трейты-');
if FaM then memo3.Lines.Add('Быстрый метаболизм');
if Cru then memo3.Lines.Add('Крушила');
if SkB then memo3.Lines.Add('Хилое тело');
if OnH then memo3.Lines.Add('Однорукий');
if Acc then memo3.Lines.Add('Точность');
if Cam then memo3.Lines.Add('Камикадзе');
if Thi then memo3.Lines.Add('Вор');
if FaS then memo3.Lines.Add('Быстрый стрелок');
if Man then memo3.Lines.Add('Маньяк');
if EvE then memo3.Lines.Add('Дурной глаз');
if GoS then memo3.Lines.Add('Добродушие');
if Che then memo3.Lines.Add('Химик');
if Sta then memo3.Lines.Add('Стабильный');
if FrB then memo3.Lines.Add('Жидкое тело');
if Ski then memo3.Lines.Add('Умелец');
if Imp then memo3.Lines.Add('Импульсивный');
Button19.Visible:=false; // Кнопка перков выключена и невидима
Button19.Enabled:=false;
LV:=1; TSP:=0; PeK:=3; LVk:=1; // Уровень, Скиллпоинты, Коэффициент взятия перков, Счетчик изменения уровня
  LiWHis[1]:=LiW; // Массив, запоминющие значение навыка на уровне
  HeWHis[1]:=HeW;
  EnWHis[1]:=EnW;
  PunHis[1]:=Pun;
  CoWHis[1]:=CoW;
  ThWHis[1]:=ThW;
  MedHis[1]:=Med;
  DocHis[1]:=Doc;
  SneHis[1]:=Sne;
  BreHis[1]:=Bre;
  ThinHis[1]:=Thin;
  TrapHis[1]:=Trap;
  SciHis[1]:=Sci;
  FixHis[1]:=Fix;
  ChaHis[1]:=Cha;
  TraHis[1]:=Tra;
  AtlHis[1]:=Atl;
  StrHis[1]:=Str;
  HPHis[1]:=HP;
DodHis[1]:=Dod;
AnCrHis[1]:=AnCr;
NoFuHis[1]:=NoFu;
LaFuHis[1]:=LaFu;
FiFuHis[1]:=FiFu;
PlFuHis[1]:=PlFu;
ExFuHis[1]:=ExFu;
ElFuHis[1]:=ElFu;
NoPrHis[1]:=NoPr;
LaPrHis[1]:=LaPr;
FiPrHis[1]:=FiPr;
PlPrHis[1]:=PlPr;
ExPrHis[1]:=ExPr;
ElPrHis[1]:=ElPr;
ACHis[1]:=AC;
LCHis[1]:=LC;
MPHis[1]:=MP;
HDHis[1]:=HD;
SRHis[1]:=SR;
RPHis[1]:=RP;
RRHis[1]:=RR;
HLHis[1]:=HL;
CCHis[1]:=CC;
STHis[1]:=ST;
PRHis[1]:=PR;
ENHis[1]:=EN;
CHHis[1]:=CH;
PHHis[1]:=PH;
SPHis[1]:=SP;
ILHis[1]:=IL;
DXHis[1]:=DX;
LUHis[1]:=LU;
if Ski then PeK:=4; // Тр. Умелец
if GoS then PeK:=2; // Тр. Добродушный
if (GoS) and (Ski) then PeK:=3;
LVs:=PeK;
Edit1.Text:=inttostr(ST);  // Основные характеристики
Edit2.Text:=inttostr(PR);
Edit3.Text:=inttostr(EN);
Edit4.Text:=inttostr(CH);
Edit5.Text:=inttostr(IL);
Edit6.Text:=inttostr(DX);
Edit7.Text:=inttostr(LU);
Memo3.Lines.Add('-Перки-');
PerkMemoHis[1]:=Memo3.Text;
end;

function BuildRefresh:boolean;
label a;
var i:byte;
begin
if LiW>300 then LiW:=300;
if HeW>300 then HeW:=300;
if EnW>300 then EnW:=300;
if Pun>300 then Pun:=300;
if CoW>300 then CoW:=300;
if ThW>300 then ThW:=300;
if Med>300 then Med:=300;
if Doc>300 then Doc:=300;
if Sne>300 then Sne:=300;
if Bre>300 then Bre:=300;
if Thin>300 then Thin:=300;
if Trap>300 then Trap:=300;
if Sci>300 then Sci:=300;
if Fix>300 then Fix:=300;
if Cha>300 then Cha:=300;
if Tra>300 then Tra:=300;
if Atl>300 then Atl:=300;
if Str>300 then Str:=300;
if LV=LVk then goto a; // Угасание кнопки, если перк выбран, но уровень не меняется
if LV mod PeK = 0 then PeP := true; // Условие появления кнопки перков
if (LV >= PeK) and PeP then begin // Условие неугасания кнопки, если уровень взятия перка пропущен
  form2.Button19.Visible:=true;
  form2.Button19.Enabled:=true;
end else begin
form2.Button19.Visible:=false;
form2.Button19.Enabled:=false;
end;
a:if LV>LVk then begin // Запоминание навыка при увеличении уровня
LiWHis[LV]:=LiW;
  HeWHis[LV]:=HeW;
  EnWHis[LV]:=EnW;
  PunHis[LV]:=Pun;
  CoWHis[LV]:=CoW;
  ThWHis[LV]:=ThW;
  MedHis[LV]:=Med;
  DocHis[LV]:=Doc;
  SneHis[LV]:=Sne;
  BreHis[LV]:=Bre;
  ThinHis[LV]:=Thin;
  TrapHis[LV]:=Trap;
  SciHis[LV]:=Sci;
  FixHis[LV]:=Fix;
  ChaHis[LV]:=Cha;
  TraHis[LV]:=Tra;
  AtlHis[LV]:=Atl;
  StrHis[LV]:=Str;
  HPHis[LV]:=HP;
  DodHis[LV]:=Dod;
  AnCrHis[LV]:=AnCr;
  NoFuHis[LV]:=NoFu;
  LaFuHis[LV]:=LaFu;
  FiFuHis[LV]:=FiFu;
  PlFuHis[LV]:=PlFu;
  ExFuHis[LV]:=ExFu;
  ElFuHis[LV]:=ElFu;
  NoPrHis[LV]:=NoPr;
  LaPrHis[LV]:=LaPr;
  FiPrHis[LV]:=FiPr;
  PlPrHis[LV]:=PlPr;
  ExPrHis[LV]:=ExPr;
  ElPrHis[LV]:=ElPr;
  ACHis[LV]:=AC;
  LCHis[LV]:=LC;
  SPHis[LV]:=SP;
  MPHis[LV]:=MP;
  HDHis[LV]:=HD;
  PHHis[LV]:=PH;
  SRHis[LV]:=SR;
  RPHis[LV]:=RP;
  RRHis[LV]:=RR;
  HLHis[LV]:=HL;
  CCHis[LV]:=CC;
  STHis[LV]:=ST;
  PRHis[LV]:=PR;
  ENHis[LV]:=EN;
  CHHis[LV]:=CH;
  ILHis[LV]:=IL;
  DXHis[LV]:=DX;
  LUHis[LV]:=LU;
  PerkMemoHis[LV]:=form2.Memo3.Text;
  for i:= 0 to 160 do
   if Perks[i] = true then PerksHis[LV,i]:=1 else PerksHis[LV,i]:=0;
  for i:=0 to 5 do
   BookHis[LV,i]:=Book[i];
end;
if LV<LVk then begin // Откат навыка при уменьшении уровня
   LiW:=LiWHis[LV];
   HeW:=HeWHis[LV];
   EnW:=EnWHis[LV];
   Pun:=PunHis[LV];
   CoW:=CoWHis[LV];
   ThW:=ThWHis[LV];
   Med:=MedHis[LV];
   Doc:=DocHis[LV];
   Sne:=SneHis[LV];
   Bre:=BreHis[LV];
   Thin:=ThinHis[LV];
   Trap:=TrapHis[LV];
   Sci:=SciHis[LV];
   Fix:=FixHis[LV];
   Cha:=ChaHis[LV];
   Tra:=TraHis[LV];
   Atl:=AtlHis[LV];
   Str:=StrHis[LV];
   TSP:=SPk;
   HP:=HPHis[LV];
   Dod:=DodHis[LV];
   AnCr:=AnCrHis[LV];
   NoFu:=NoFuHis[LV];
   LaFu:=LaFuHis[LV];
   FiFu:=FiFuHis[LV];
   PlFu:=PlFuHis[LV];
   ExFu:=ExFuHis[LV];
   ElFu:=ElFuHis[LV];
   NoPr:=NoPrHis[LV];
   LaPr:=LaPrHis[LV];
   FiPr:=FiPrHis[LV];
   PlPr:=PlPrHis[LV];
   ExPr:=ExPrHis[LV];
   ElPr:=ElPrHis[LV];
   AC:=ACHis[LV];
   MP:=MPHis[LV];
   LC:=LCHis[LV];
   PH:=PHHis[LV];
   HD:=HDHis[LV];
   SR:=SRHis[LV];
   RP:=RPHis[LV];
   RR:=RRHis[LV];
   HL:=HLHis[LV];
   CC:=CCHis[LV];
   SP:=SPHis[LV];
   ST:=STHis[LV];
   PR:=PRHis[LV];
   EN:=ENHis[LV];
   CH:=CHHis[LV];
   IL:=ILHis[LV];
   DX:=DXHis[LV];
   LU:=LUHis[LV];
   form2.Memo3.Text:=PerkMemoHis[LV];
   for i:= 0 to 160 do
    if PerksHis[LV,i] = 1 then Perks[i]:=true else Perks[i]:=false;
   for i:=0 to 6 do
    BookHis[LV,i]:=Book[i];
end;
form2.Memo2.Lines.Strings[1]:=inttostr(Book[0])+'/10';
form2.Memo2.Lines.Strings[3]:=inttostr(Book[1])+'/10';
form2.Memo2.Lines.Strings[5]:=inttostr(Book[2])+'/10';
form2.Memo2.Lines.Strings[7]:=inttostr(Book[3])+'/10';
form2.Memo2.Lines.Strings[9]:=inttostr(Book[4])+'/10';
form2.Memo2.Lines.Strings[11]:=inttostr(Book[6])+'/10';
  form2.label30.Caption:=inttostr(LiW)+'%'; // Вывод навыков
  form2.label31.Caption:=inttostr(HeW)+'%';
  form2.label32.Caption:=inttostr(EnW)+'%';
  form2.label33.Caption:=inttostr(Pun)+'%';
  form2.label34.Caption:=inttostr(CoW)+'%';
  form2.label35.Caption:=inttostr(ThW)+'%';
  form2.label36.Caption:=inttostr(Med)+'%';
  form2.label37.Caption:=inttostr(Doc)+'%';
  form2.label38.Caption:=inttostr(Sne)+'%';
  form2.label39.Caption:=inttostr(Bre)+'%';
  form2.label40.Caption:=inttostr(Thin)+'%';
  form2.label41.Caption:=inttostr(Trap)+'%';
  form2.label42.Caption:=inttostr(Sci)+'%';
  form2.label43.Caption:=inttostr(Fix)+'%';
  form2.label44.Caption:=inttostr(Cha)+'%';
  form2.label45.Caption:=inttostr(Tra)+'%';
  form2.label46.Caption:=inttostr(Atl)+'%';
  form2.label47.Caption:=inttostr(Str)+'%';
  Form2.Edit9.Text:=inttostr(LV); // .. уровня
  Form2.Edit8.Text:=inttostr(TSP); // .. очков навыков
  Form2.label26.Caption:=inttostr(HP); // Блок с хп и прочим
  Form2.label49.Caption:=inttostr(Trunc(Dod))+'%';
  Form2.label50.Caption:=inttostr(AnCr)+'%';
  Form2.label51.Caption:=inttostr(NoFu);
  Form2.label52.Caption:=inttostr(LaFu);
  Form2.label53.Caption:=inttostr(FiFu);
  Form2.label54.Caption:=inttostr(PlFu);
  Form2.label55.Caption:=inttostr(ExFu);
  Form2.label56.Caption:=inttostr(ElFu);
  Form2.label58.Caption:=inttostr(NoPr)+'%';
  Form2.label59.Caption:=inttostr(LaPr)+'%';
  Form2.label60.Caption:=inttostr(FiPr)+'%';
  Form2.label61.Caption:=inttostr(PlPr)+'%';
  Form2.label62.Caption:=inttostr(ExPr)+'%';
  Form2.label63.Caption:=inttostr(ElPr)+'%';
  Form2.label74.Caption:=inttostr(AC); // Блок с ОД и прочим
  Form2.label73.Caption:=inttostr(Trunc(MP));
  Form2.label72.Caption:=inttostr(Round(LC));
  Form2.label71.Caption:=inttostr(HD);
  Form2.label70.Caption:=inttostr(SR);
  Form2.label69.Caption:=floattostr(RP);
  Form2.label68.Caption:=floattostr(RR);
  Form2.label67.Caption:=inttostr(PH);
  Form2.label65.Caption:=inttostr(Trunc(HL));
  Form2.label66.Caption:=inttostr(CC)+'%';
  Form2.Edit1.text:=inttostr(ST); // Основные характеристики
  Form2.Edit2.text:=inttostr(PR);
  Form2.Edit3.text:=inttostr(EN);
  Form2.Edit4.text:=inttostr(CH);
  Form2.Edit5.text:=inttostr(IL);
  Form2.Edit6.text:=inttostr(DX);
  Form2.Edit7.text:=inttostr(LU);
LVk:=LV; // Обновление счётчика уровнz
  end;

procedure TForm2.Button1Click(Sender: TObject); // Откат на Форму 1
begin
Memo3.Clear;
form2.hide;
form1.Show;
end;

procedure TForm2.Button2Click(Sender: TObject); // Увеличить уровень
label en,eb;
begin
if LV=99 then goto en;
if (LV>=28) and (LV<>99) then goto eb;
SPk+=SP;
TSP+=SP;
eb:LV+=1;
if (LV>=30) and (LV mod 3 = 0) then HP+=1;
en:BuildRefresh;
end;

procedure TForm2.Button3Click(Sender: TObject); // Уменьшить уровень
label en,eb;
begin
if (LV=1) then goto en;
if (LV>=29) then goto eb;
SPk-=SP;
TSP-=SP;
eb:LV-=1;
en:BuildRefresh;
end;

// Книги
// +
procedure TForm2.Button4Click(Sender: TObject);
begin
if (Book[0]>=0) and (Book[0]<10) then begin
if LiW<=100 then LiW+=6
  else if (LiW>=101) and (LiW<=125) then LiW+=3
  else if (LiW>=126) and (LiW<=150) then LiW+=2
  else if (LiW>=151) and (LiW<=175) then begin LiW+=1; LiWB+=0.5; end
  else if (LiW>=176) and (LiW<=199) then begin LiW+=1; LiWB+=0.2; end
  else if (LiW>=200) and (LiW<=300) then LiW+=1;
if Frac(LiWB) = 0 then LiW+=Trunc(LiWB);
Book[0]+=1;
Memo2.Lines.Strings[1]:=inttostr(Book[0])+'/10'; end;
BuildRefresh;
end;

procedure TForm2.Button10Click(Sender: TObject);
begin
if (Book[1]>=0) and (Book[1]<10) then begin
if Med<=100 then Med+=6
  else if (Med>=101) and (Med<=125) then Med+=3
  else if (Med>=126) and (Med<=150) then Med+=2
  else if (Med>=151) and (Med<=175) then begin Med+=1; MedB+=0.5; end
  else if (Med>=176) and (Med<=199) then begin Med+=1; MedB+=0.2; end
  else if (Med>=200) and (Med<=300) then Med+=1;
if Frac(MedB) = 0 then Med+=Trunc(MedB);
Book[1]+=1;
Memo2.Lines.Strings[3]:=inttostr(Book[1])+'/10'; end;
BuildRefresh;
end;

procedure TForm2.Button9Click(Sender: TObject);
begin
if (Book[2]>=0) and (Book[2]<10) then begin
if Sci<=100 then Sci+=6
  else if (Sci>=101) and (Sci<=125) then Sci+=3
  else if (Sci>=126) and (Sci<=150) then Sci+=2
  else if (Sci>=151) and (Sci<=175) then begin Sci+=1; SciB+=0.5; end
  else if (Sci>=176) and (Sci<=199) then begin Sci+=1; SciB+=0.2; end
  else if (Sci>=200) and (Sci<=300) then Sci+=1;
if Frac(SciB) = 0 then Sci+=Trunc(SciB);
Book[2]+=1;
Memo2.Lines.Strings[5]:=inttostr(Book[2])+'/10'; end;
BuildRefresh;
end;

procedure TForm2.Button8Click(Sender: TObject);
begin
if (Book[3]>=0) and (Book[3]<10) then begin
if Fix<=100 then Fix+=6
  else if (Fix>=101) and (Fix<=125) then Fix+=3
  else if (Fix>=126) and (Fix<=150) then Fix+=2
  else if (Fix>=151) and (Fix<=175) then begin Fix+=1; FixB+=0.5; end
  else if (Fix>=176) and (Fix<=199) then begin Fix+=1; FixB+=0.2; end
  else if (Fix>=200) and (Fix<=300) then Fix+=1;
if Frac(FixB) = 0 then Fix+=Trunc(FixB);
Book[3]+=1;
Memo2.Lines.Strings[7]:=inttostr(Book[3])+'/10'; end;
BuildRefresh;
end;

procedure TForm2.Button7Click(Sender: TObject);
begin
if (Book[4]>=0) and (Book[4]<10) then begin
if Str<=100 then Str+=6
  else if (Str>=101) and (Str<=125) then Str+=3
  else if (Str>=126) and (Str<=150) then Str+=2
  else if (Str>=151) and (Str<=175) then begin Str+=1; StrB+=0.5; end
  else if (Str>=176) and (Str<=199) then begin Str+=1; StrB+=0.2; end
  else if (Str>=200) and (Str<=300) then Str+=1;
if Frac(StrB) = 0 then Str+=Trunc(StrB);
Book[4]+=1;
Memo2.Lines.Strings[9]:=inttostr(Book[4])+'/10'; end;
BuildRefresh;
end;

// Довоенки

procedure TForm2.Button5Click(Sender: TObject);
begin
if (Book[6]>=0) and (Book[6]<10) then begin
if EnW<=100 then EnW+=6
  else if (EnW>=101) and (EnW<=125) then EnW+=3
  else if (EnW>=126) and (EnW<=150) then EnW+=2
  else if (EnW>=151) and (EnW<=175) then begin EnW+=1; EnWB+=0.5; end
  else if (EnW>=176) and (EnW<=199) then begin EnW+=1; EnWB+=0.2; end
  else if (EnW>=200) and (EnW<=300) then EnW+=1;
if Frac(EnWB) = 0 then EnW+=Trunc(EnWB);
Book[6]+=1;
Memo2.Lines.Strings[11]:=inttostr(Book[6])+'/10'; end;
BuildRefresh;
end;

// -

procedure TForm2.Button17Click(Sender: TObject);
begin
if (Book[0]>=1) and (Book[0]<11) then begin
if Frac(LiWB) = 0 then LiW-=Trunc(LiWB);
if  LiW<=100 then LiW-=6
  else if (LiW>=101) and (LiW<=125) then LiW-=3
  else if (LiW>=126) and (LiW<=150) then LiW-=2
  else if (LiW>=151) and (LiW<=175) then begin LiW-=1; LiWB-=0.5; end
  else if (LiW>=176) and (LiW<=199) then begin LiW-=1; LiWB-=0.2; end
  else if (LiW>=200) and (LiW<=300) then LiW-=1;
Book[0]-=1;
Memo2.Lines.Strings[1]:=inttostr(Book[0])+'/10'; end;
BuildRefresh;
end;

procedure TForm2.Button16Click(Sender: TObject);
begin
if (Book[1]>=1) and (Book[1]<11) then begin
if Frac(MedB) = 0 then Med-=Trunc(MedB);
if  Med<=100 then Med-=6
  else if (Med>=101) and (Med<=125) then Med-=3
  else if (Med>=126) and (Med<=150) then Med-=2
  else if (Med>=151) and (Med<=175) then begin Med-=1; MedB-=0.5; end
  else if (Med>=176) and (Med<=199) then begin Med-=1; MedB-=0.2; end
  else if (Med>=200) and (Med<=300) then Med-=1;
Book[1]-=1;
Memo2.Lines.Strings[3]:=inttostr(Book[1])+'/10'; end;
BuildRefresh;
end;

procedure TForm2.Button15Click(Sender: TObject);
begin
if (Book[2]>=1) and (Book[2]<11) then begin
if Frac(SciB) = 0 then Sci-=Trunc(SciB);
if  Sci<=100 then Sci-=6
  else if (Sci>=101) and (Sci<=125) then Sci-=3
  else if (Sci>=126) and (Sci<=150) then Sci-=2
  else if (Sci>=151) and (Sci<=175) then begin Sci-=1; SciB-=0.5; end
  else if (Sci>=176) and (Sci<=199) then begin Sci-=1; SciB-=0.2; end
  else if (Sci>=200) and (Sci<=300) then Sci-=1;
Book[2]-=1;
Memo2.Lines.Strings[5]:=inttostr(Book[2])+'/10'; end;
BuildRefresh;
end;

procedure TForm2.Button14Click(Sender: TObject);
begin
if (Book[3]>=1) and (Book[3]<11) then begin
if Frac(FixB) = 0 then Fix-=Trunc(FixB);
if  Fix<=100 then Fix-=6
  else if (Fix>=101) and (Fix<=125) then Fix-=3
  else if (Fix>=126) and (Fix<=150) then Fix-=2
  else if (Fix>=151) and (Fix<=175) then begin Fix-=1; FixB-=0.5; end
  else if (Fix>=176) and (Fix<=199) then begin Fix-=1; FixB-=0.2; end
  else if (Fix>=200) and (Fix<=300) then Fix-=1;
Book[3]-=1;
Memo2.Lines.Strings[7]:=inttostr(Book[3])+'/10'; end;
BuildRefresh;
end;

procedure TForm2.Button13Click(Sender: TObject);
begin
if (Book[4]>=1) and (Book[4]<11) then begin
if Frac(StrB) = 0 then Str-=Trunc(StrB);
if  Str<=100 then Str-=6
  else if (Str>=101) and (Str<=125) then Str-=3
  else if (Str>=126) and (Str<=150) then Str-=2
  else if (Str>=151) and (Str<=175) then begin Str-=1; StrB-=0.5; end
  else if (Str>=176) and (Str<=199) then begin Str-=1; StrB-=0.2; end
  else if (Str>=200) and (Str<=300) then Str-=1;
Book[4]-=1;
Memo2.Lines.Strings[9]:=inttostr(Book[4])+'/10'; end;
BuildRefresh;
end;

// Довоенки

procedure TForm2.Button11Click(Sender: TObject);
begin
if (Book[6]>=1) and (Book[6]<11) then begin
if Frac(EnWB) = 0 then EnW-=Trunc(EnWB);
if  EnW<=100 then EnW-=6
  else if (EnW>=101) and (EnW<=125) then EnW-=3
  else if (EnW>=126) and (EnW<=150) then EnW-=2
  else if (EnW>=151) and (EnW<=175) then begin EnW-=1; EnWB-=0.5; end
  else if (EnW>=176) and (EnW<=199) then begin EnW-=1; EnWB-=0.2; end
  else if (EnW>=200) and (EnW<=300) then EnW-=1;
Book[6]-=1;
Memo2.Lines.Strings[13]:=inttostr(Book[6])+'/10'; end;
BuildRefresh;
end;

// Квесты

procedure TForm2.CheckGroup1ItemClick(Sender: TObject; Index: integer);
var i: byte;
begin
case index of
0:if Que[0] then begin // Секреты ремонта
  Que[0]:=false;
  Fix-=5;
  BuildRefresh; end else begin
    Que[0]:=true;
    Fix+=5;
    BuildRefresh; end;
1:if Que[1] then begin // Скиталец Смайли
  Que[1]:=false;
  Str:=StrHis[LV];
  BuildRefresh; end else begin
   Que[1]:=true;
    if Str<10 then Str+=60
    else if (Str<20) and (Str>=10) then Str+=50
    else if (Str<30) and (Str>=20) then Str+=40
    else if (Str<40) and (Str>=30) then Str+=30
    else if (Str<50) and (Str>=40) then Str+=20
    else if (Str<60) and (Str>=50) then Str+=10;
    BuildRefresh; end;
2:if Que[2] then begin // +2 Скитальца
  Que[2]:=false;
  Str-=2;
  BuildRefresh; end else begin
    Que[2]:=true;
    Str+=2;
    BuildRefresh; end;
3:if Que[3] then begin // Рукопашка +30
  Que[3]:=false;
  Pun-=30;
  BuildRefresh; end else begin
    Que[3]:=true;
    Pun+=30;
    BuildRefresh; end;
4:if Que[4] then begin // ХП в Яме
  Que[4]:=false;
  HP-=CH;
  BuildRefresh; end else begin
    Que[4]:=true;
    HP+=CH;
    BuildRefresh; end;
5:if Que[5] then begin // + к радиусу в Яме
  Que[5]:=false;
  SR-=1;
  BuildRefresh; end else begin
    Que[5]:=true;
    SR+=1;
    BuildRefresh; end;
6:if Que[6] then begin // Квесты Арройо
  Que[6]:=false;
  Trap-=5;
  Tra-=1;
  Str-=1;
  Bre-=Trunc(BreB);
  BreB:=0;
  BuildRefresh; end else begin
    Que[6]:=true;
    Trap+=5;
    Tra+=1;
    Str+=1;
  for i:=0 to 2 do begin
  if Bre<=100 then BreB+=6
  else if (Bre>=101) and (Bre<=125) then BreB+=3
  else if (Bre>=126) and (Bre<=150) then BreB+=2
  else if (Bre>=151) and (Bre<=175) then BreB+=1.5
  else if (Bre>=176) and (Bre<=199) then BreB+=1.2
  else if (Bre>=200) and (Bre<=300) then BreB+=1;
  end;
  Bre+=Trunc(BreB);
  BuildRefresh; end;
7:if Que[7] then begin // +12 КБ
  Que[7]:=false;
  AC-=12;
  BuildRefresh; end else begin
    Que[7]:=true;
    AC+=12;
    BuildRefresh; end;
8:if Que[8] then begin // +ОД в ГУ
  Que[8]:=false;
  MP-=1;
  BuildRefresh; end else begin
    Que[8]:=true;
    MP+=1;
    BuildRefresh; end;
9:if Que[9] then begin // +3 к боевым
  Que[9]:=false;
  LiW-=3;
  HeW-=3;
  EnW-=3;
  Pun-=3;
  CoW-=3;
  BuildRefresh; end else begin
    Que[9]:=true;
    LiW+=3;
    HeW+=3;
    EnW+=3;
    Pun+=3;
    CoW+=3;
    BuildRefresh; end;
10:if Que[10] then begin // Торговля +5
  Que[10]:=false;
  Tra-=5;
  BuildRefresh; end else begin
    Que[10]:=true;
    Tra+=5;
    BuildRefresh; end;
11:if Que[11] then begin // Торговля +7
  Que[11]:=false;
  Tra-=7;
  BuildRefresh; end else begin
    Que[11]:=true;
    Tra+=7;
    BuildRefresh; end;
12:if Que[12] then begin // Торговля до 240
  Que[12]:=false;
  Tra:=TraHis[LV];
  BuildRefresh; end else begin
    Que[12]:=true;
    Tra:=240;
    BuildRefresh; end;
13:if Que[13] then begin // Холодное оружие +10
  Que[13]:=false;
  CoW-=10;
  BuildRefresh; end else begin
    Que[13]:=true;
    CoW+=10;
    BuildRefresh; end;
14:if Que[14] then begin // Письмо Валери
  Que[14]:=false;
  Fix-=10;
  LiW-=10;
  BuildRefresh; end else begin
    Que[14]:=true;
    Fix+=10;
    LiW+=10;
    BuildRefresh; end;
15:if Que[15] then begin // Боевой имплант
   Que[15]:=false;
   LiW:=LiWHis[LVk];
   HeW:=HeWHis[LVk];
   EnW:=EnWHis[LVk];
   Pun:=PunHis[LVk];
   CoW:=CoWHis[LVk];
   ThW:=ThWHis[LVk];
   Fix:=FixHis[LVk];
  BuildRefresh; end else begin
    Que[15]:=true;
    form2.Enabled:=false;
    form4.show;
    form4.setfocus;
    BuildRefresh; end;
16:if Que[16] then begin // Мед. имплант
   Que[16]:=false;
   Med:=MedHis[LVk];
   Doc:=DocHis[LVk];
   Dod:=DodHis[LVk];
   HP:=HPHis[LVk];
   AC:=ACHis[LVk];
   HL:=HLHis[LVk];
  BuildRefresh; end else begin
    Que[16]:=true;
    form2.Enabled:=false;
    form5.show;
    form5.setfocus;
    BuildRefresh; end;
17:if Que[17] then begin // Вспом. имплант
  Que[17]:=false;
  LC:=LCHis[LVk];
  Trap:=TrapHis[LVk];
  Sne:=SneHis[LVk];
  Cha:=ChaHis[LVk];
  Perks[104]:=false;
  Thin:=ThinHis[LVk];
  Bre:=BreHis[LVk];
  Atl:=AtlHis[LVk];
  BuildRefresh; end else begin
    Que[17]:=true;
    form2.Enabled:=false;
    form6.Show;
    form6.SetFocus;
    BuildRefresh; end;
18:if Que[18] then begin // Мастерперк Скиталец
  Que[18]:=false;
  Str-=25;
  BuildRefresh; end else begin
    Que[18]:=true;
    Str+=25;
    BuildRefresh; end;
19:if Que[19] then begin // Мастерперк Ремонт
  Que[19]:=false;
  Fix-=15;
  Sci-=5;
  BuildRefresh; end else begin
    Que[19]:=true;
    Fix+=15;
    sci+=5;
    BuildRefresh; end;
20:if Que[20] then begin // Мастерперк Наука
    Que[20]:=false;
    Sci-=15;
    Fix-=5;
    BuildRefresh; end else begin
      Que[20]:=true;
      Sci+=15;
      Fix+=5;
      BuildRefresh; end;
21:if Que[21] then begin // Мастерперк Санитар
  Que[21]:=false;
  Med-=10;
  Doc-=10;
  BuildRefresh; end else begin
    Que[21]:=true;
    Med+=10;
    Doc+=10;
    BuildRefresh; end;
22:if Que[22] then begin
Que[22]:=false;
HP:=HPHis[LVk];
AC:=ACHis[LVk];
LC:=LCHis[LVk];
TSP:=TSPHis[LVk];
for i:=0 to 4 do form7.memo1.lines.Strings[i]:=''; Medal:=196; MedSP:=0; MedLC:=0; MedHP:=0; MedAC:=0; ManySP:=false;
BuildRefresh; end else begin
Que[22]:=true;
Form7.Show;
form7.SetFocus;
form2.Enabled:=false;
BuildRefresh; end; end; end;

procedure TForm2.FormActivate(Sender: TObject);
begin
  BuildRefresh;
end;

procedure TForm2.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
application.Terminate;
end;

procedure Tform2.PerkCapt; // Свойства перков
var i, e:byte;
begin
for i := 0 to 150 do begin
if Perks[i]=true then e:=1 else e:=0;
if e<>PerksHis[LV,i] then PCa[i]:=0;
end;
for i := 0 to 150 do
if Perks[i] and PerksS then begin
if (Perks[0]) and (PCa[0]=0) then begin PerksS:=false; PCa[0]+=1; Memo3.Lines.Add('Бонус Движения'); end;                    //
if (Perks[1]) and (PCa[1]=0) then begin PerksS:=false; PCa[1]+=1; Memo3.Lines.Add('Быстрая реакция'); PH+=4; end;             //
if (Perks[2]) and (PCa[2]=0) then begin PerksS:=false; PCa[2]+=1; Memo3.Lines.Add('Больше крит. атак'); CC+=10; end;
if (Perks[3]) and (PCa[3]=0) then begin PerksS:=false; PCa[3]+=1; Memo3.Lines.Add('Переноска'); Atl+=50; LC+=100; end;  //
if (Perks[4]) and (PCa[4]=0) then begin PerksS:=false; PCa[4]+=1; Memo3.Lines.Add('Образование'); TSP+=50; end;
if (Perks[5]) and (PCa[5]=0) then begin PerksS:=false; PCa[5]+=1; Memo3.Lines.Add('Самоделкин'); Sci+=20; Fix+=10; end;  //
if (Perks[6]) and (PCa[6]=0) then begin PerksS:=false; PCa[6]+=1; Memo3.Lines.Add('Медик'); Med+=10; Doc+=10; end;
if (Perks[7]) and (PCa[7]=0) then begin PerksS:=false; PCa[7]+=1; Memo3.Lines.Add('Следопыт'); end;                    //
if (Perks[8]) and (PCa[8]=0) then begin PerksS:=false; PCa[8]+=1; Memo3.Lines.Add('Оптимизация'); end;                    //
if (Perks[9]) and (PCa[9]=0) then begin PerksS:=false; PCa[9]+=1; Memo3.Lines.Add('Самоучка'); end;                    //
if (Perks[10]) and (PCa[10]=0) then begin PerksS:=false; PCa[10]+=1; Memo3.Lines.Add('Осведомлённость'); end;                   //
if (Perks[11]) and (PCa[11]=0) then begin PerksS:=false; PCa[11]+=1; Memo3.Lines.Add('Эгоист'); end;                   //
if (Perks[12]) and (PCa[12]=0) then begin PerksS:=false; PCa[12]+=1; Memo3.Lines.Add('Мастер ближнего боя'); end;                   //
if (Perks[13]) and (PCa[13]=0) then begin PerksS:=false; PCa[13]+=1; Memo3.Lines.Add('Бдительность'); SR+=3; end;            //
if (Perks[14]) and (PCa[14]=0) then begin PerksS:=false; PCa[14]+=1; Memo3.Lines.Add('Наблюдательность'); IL+=1; SP+=2; end;            //
if (Perks[15]) and (PCa[15]=0) then begin PerksS:=false; PCa[15]+=1; Memo3.Lines.Add('Вор'); Sne+=10; Bre+=25; Thin+=25; Trap+=25; end;
if (Perks[16]) and (PCa[16]=0) then begin PerksS:=false; PCa[16]+=1; Memo3.Lines.Add('Обращение с оружием'); end;                   //
if (Perks[17]) and (PCa[17]=0) then begin PerksS:=false; PCa[17]+=1; Memo3.Lines.Add('Быстрота'); MP+=1; end;
if (Perks[18]) and (PCa[18]=0) then begin PerksS:=false; PCa[18]+=1; Memo3.Lines.Add('Флаг удачи'); end;                   //
if (Perks[19]) and (PCa[19]=0) then begin PerksS:=false; PCa[19]+=1; Memo3.Lines.Add('Стиляга'); end;                   //
if (Perks[20]) and (PCa[20]=0) then begin PerksS:=false; PCa[20]+=1; Memo3.Lines.Add('Бонус точности'); end;                   //
if (Perks[21]) and (PCa[21]=0) then begin PerksS:=false; PCa[21]+=1; Memo3.Lines.Add('Быстрое лечение'); HL+=CH*3 end;          //
if (Perks[22]) and (PCa[22]=0) then begin PerksS:=false; PCa[22]+=1; Memo3.Lines.Add('Крутизна'); NoFu+=2; FiFu+=2; NoPr+=5; FiPr+=5; end;
if (Perks[23]) and (PCa[23]=0) then begin PerksS:=false; PCa[23]+=1; Memo3.Lines.Add('Меткость'); if PR<=3 then PR+=2; SR+=6; PH+=4; SR+=6; end;  //
if (Perks[24]) and (PCa[24]=0) then begin PerksS:=false; PCa[24]+=1; Memo3.Lines.Add('Двуличный'); end;                   //
if (Perks[25]) and (PCa[25]=0) then begin PerksS:=false; PCa[25]+=1; Memo3.Lines.Add('Человек действия'); MP+=1; end;
if (Perks[26]) and (PCa[26]=0) then begin PerksS:=false; PCa[26]+=1; Memo3.Lines.Add('Счастливчик'); end;                   //
if (Perks[27]) and (PCa[27]=0) then begin PerksS:=false; PCa[27]+=1; Memo3.Lines.Add('Фанат дробовиков'); LiW+=30; Fix+=20; end; //
if (Perks[28]) and (PCa[28]=0) then begin PerksS:=false; PCa[28]+=1; Memo3.Lines.Add('Приведение'); Sne+=40; end;          //
if (Perks[29]) and (PCa[29]=0) then begin PerksS:=false; PCa[29]+=1; Memo3.Lines.Add('Отличник'); PlPr+=5; LaPr+=5; ElPr+=5; end; //
if (Perks[30]) and (PCa[30]=0) then begin PerksS:=false; PCa[30]+=1; Memo3.Lines.Add('Непоседа'); HP+=ST*5; end;         //
if (Perks[31]) and (PCa[31]=0) then begin PerksS:=false; PCa[31]+=1; Memo3.Lines.Add('Полевой санитар'); end;                   //
if (Perks[32]) and (PCa[32]=0) then begin PerksS:=false; PCa[32]+=1; Memo3.Lines.Add('Крутой парень'); end;                   //
if (Perks[33]) and (PCa[33]=0) then begin PerksS:=false; PCa[33]+=1; Memo3.Lines.Add('Ковбой'); end;                   //
if (Perks[34]) and (PCa[34]=0) then begin PerksS:=false; PCa[34]+=1; Memo3.Lines.Add('Голем'); end;                   //
if (Perks[35]) and (PCa[35]=0) then begin PerksS:=false; PCa[35]+=1; Memo3.Lines.Add('Ярость'); end;                   //
if (Perks[36]) and (PCa[36]=0) then begin PerksS:=false; PCa[36]+=1; Memo3.Lines.Add('Атлет'); Atl+=50; end;          //
if (Perks[37]) and (PCa[37]=0) then begin PerksS:=false; PCa[37]+=1; Memo3.Lines.Add('Получить Силу'); ST+=1; AnCr+=2;
 if ST > 6 then HD+=1;
 if SkB then LC+=Round((25+ST*15)*0.453)-((25+(ST-1)*15)*0.453) else LC+=Round((25+ST*25)*0.453)-((25+(ST-1)*25)*0.453); HP+=20; end;
if (Perks[38]) and (PCa[38]=0) then begin PerksS:=false; PCa[38]+=1; Memo3.Lines.Add('Получить Восприятие'); PR+=1; SR+=3; PH+=2; HP+=20; end;
if (Perks[39]) and (PCa[39]=0) then begin PerksS:=false; PCa[39]+=1; Memo3.Lines.Add('Получить Выносливость'); EN+=1; RP+=5; RR+=2; HP+=20; end;
if (Perks[40]) and (PCa[40]=0) then begin PerksS:=false; PCa[40]+=1; Memo3.Lines.Add('Получить Харизму'); CH+=1; HL+=1.5; HP+=20; end;
if (Perks[41]) and (PCa[41]=0) then begin PerksS:=false; PCa[41]+=1; Memo3.Lines.Add('Получить Интеллект'); IL+=1; SP+=2; HP+=20; end;
if (Perks[42]) and (PCa[42]=0) then begin PerksS:=false; PCa[42]+=1; Memo3.Lines.Add('Получить Ловкость'); DX+=1; MP+=1/3; AC+=1; HP+=20; end;
if (Perks[43]) and (PCa[43]=0) then begin PerksS:=false; PCa[43]+=1; Memo3.Lines.Add('Получить Удачу'); LU+=1; CC+=1; HP+=20; end;
if (Perks[44]) and (PCa[44]=0) then begin PerksS:=false; PCa[44]+=1; Memo3.Lines.Add('Верткость'); end;                   //
if (Perks[45]) and (PCa[45]=0) then begin PerksS:=false; PCa[45]+=1; Memo3.Lines.Add('Лёгкие шаги'); FiFu+=5; ExPr+=15; end;//
if (Perks[46]) and (PCa[46]=0) then begin PerksS:=false; PCa[46]+=1; Memo3.Lines.Add('Человек-глыба'); end;                   //
if (Perks[47]) and (PCa[47]=0) then begin PerksS:=false; PCa[47]+=1; Memo3.Lines.Add('Опытный медик'); end;                   //
if (Perks[48]) and (PCa[48]=0) then begin PerksS:=false; PCa[48]+=1; Memo3.Lines.Add('Зоркий'); end;                   //
if (Perks[49]) and (PCa[49]=0) then begin PerksS:=false; PCa[49]+=1; Memo3.Lines.Add('Цепной пёс'); end;                   //
if (Perks[50]) and (PCa[50]=0) then begin PerksS:=false; PCa[50]+=1; Memo3.Lines.Add('Прицел'); end;                   //
if (Perks[51]) and (PCa[51]=0) then begin PerksS:=false; PCa[51]+=1; Memo3.Lines.Add('Лечение'); end;                   //
if (Perks[52]) and (PCa[52]=0) then begin PerksS:=false; PCa[52]+=1; Memo3.Lines.Add('Лучшие крит.атаки'); end;                   //
if (Perks[53]) and (PCa[53]=0) then begin PerksS:=false; PCa[53]+=1; Memo3.Lines.Add('Увёртливость'); Dod+=10; end;          //
if (Perks[54]) and (PCa[54]=0) then begin PerksS:=false; PCa[54]+=1; Memo3.Lines.Add('Вор-профессионал'); Bre+=40; Thin+=40; end;//
if (Perks[55]) and (PCa[55]=0) then begin PerksS:=false; PCa[55]+=1; Memo3.Lines.Add('Ящерица'); end;                   //
if (Perks[56]) and (PCa[56]=0) then begin PerksS:=false; PCa[56]+=1; Memo3.Lines.Add('Глаза и уши'); PR+=2; SR+=6; PH+=4; end;
if (Perks[57]) and (PCa[57]=0) then begin PerksS:=false; PCa[57]+=1; Memo3.Lines.Add('Пироманьяк'); end;                   //
if (Perks[58]) and (PCa[58]=0) then begin PerksS:=false; PCa[58]+=1; Memo3.Lines.Add('Прыгучесть'); MP+=1; end;            //
if (Perks[59]) and (PCa[59]=0) then begin PerksS:=false; PCa[59]+=1; Memo3.Lines.Add('Токсиколог'); end;                   //
if (Perks[60]) and (PCa[60]=0) then begin PerksS:=false; PCa[60]+=1; Memo3.Lines.Add('Огневая поддержка'); ThW+=20; end;          //
if (Perks[61]) and (PCa[61]=0) then begin PerksS:=false; PCa[61]+=1; Memo3.Lines.Add('Прищур'); CC+=10; end;           //
if (Perks[62]) and (PCa[62]=0) then begin PerksS:=false; PCa[62]+=1; Memo3.Lines.Add('Хитрость'); HP+=30; Dod+=5; Atl+=50; end;   //
if (Perks[63]) and (PCa[63]=0) then begin PerksS:=false; PCa[63]+=1; Memo3.Lines.Add('Мастер'); end;                   //
if (Perks[64]) and (PCa[64]=0) then begin PerksS:=false; PCa[64]+=1; Memo3.Lines.Add('Полевой медик'); Med+=20; Doc+=30; end; //
if (Perks[65]) and (PCa[65]=0) then begin PerksS:=false; PCa[65]+=1; Memo3.Lines.Add('Партизанская граната'); end;                   //
if (Perks[66]) and (PCa[66]=0) then begin PerksS:=false; PCa[66]+=1; Memo3.Lines.Add('Воодушевление'); Dod+=DX*2; end;        //
if (Perks[67]) and (PCa[67]=0) then begin PerksS:=false; PCa[67]+=1; Memo3.Lines.Add('Удачный промах'); MP+=1; end;            //
if (Perks[68]) and (PCa[68]=0) then begin PerksS:=false; PCa[68]+=1; Memo3.Lines.Add('Ветеран'); HP+=30; end;           //
if (Perks[69]) and (PCa[69]=0) then begin PerksS:=false; PCa[69]+=1; Memo3.Lines.Add('Мутация'); HP+=20; TSP+=100; end;
if (Perks[70]) and (PCa[70]=0) then begin PerksS:=false; PCa[70]+=1; Memo3.Lines.Add('Регенерация'); HL+=25; end;           //
if (Perks[71]) and (PCa[71]=0) then begin PerksS:=false; PCa[71]+=1; Memo3.Lines.Add('Крепкий орешек'); end;                   //
if (Perks[72]) and (PCa[72]=0) then begin PerksS:=false; PCa[72]+=1; Memo3.Lines.Add('Рефлексы'); end;                   //
if (Perks[73]) and (PCa[73]=0) then begin PerksS:=false; PCa[73]+=1; Memo3.Lines.Add('Броня'); HP+=60; end;           //
if (Perks[74]) and (PCa[74]=0) then begin PerksS:=false; PCa[74]+=1; Memo3.Lines.Add('Кровопийца'); HP+=20; end;           //
if (Perks[75]) and (PCa[75]=0) then begin PerksS:=false; PCa[75]+=1; Memo3.Lines.Add('Спортсмен'); HP+=40; AC+=10; end;
if (Perks[76]) and (PCa[76]=0) then begin PerksS:=false; PCa[76]+=1; Memo3.Lines.Add('Взрывотехник'); end;                   //
if (Perks[77]) and (PCa[77]=0) then begin PerksS:=false; PCa[77]+=1; Memo3.Lines.Add('Живчик'); HP+=40; HL+=CH*3; end;
if (Perks[78]) and (PCa[78]=0) then begin PerksS:=false; PCa[78]+=1; Memo3.Lines.Add('Боевой инженер'); Fix+=20; end;          //
if (Perks[79]) and (PCa[79]=0) then begin PerksS:=false; PCa[79]+=1; Memo3.Lines.Add('Дополнительные атаки'); end;                   //
if (Perks[80]) and (PCa[80]=0) then begin PerksS:=false; PCa[80]+=1; Memo3.Lines.Add('Иммунитет'); end;                   //
if (Perks[81]) and (PCa[81]=0) then begin PerksS:=false; PCa[81]+=1; Memo3.Lines.Add('Математик'); end;                   //
if (Perks[82]) and (PCa[82]=0) then begin PerksS:=false; PCa[82]+=1; Memo3.Lines.Add('Пробивающий удар'); end;                   //
if (Perks[83]) and (PCa[83]=0) then begin PerksS:=false; PCa[83]+=1; Memo3.Lines.Add('Старый вояка'); AnCr+=20; end;
if (Perks[84]) and (PCa[84]=0) then begin PerksS:=false; PCa[84]+=1; Memo3.Lines.Add('Боевой аналитик'); end;                   //
if (Perks[85]) and (PCa[85]=0) then begin PerksS:=false; PCa[85]+=1; Memo3.Lines.Add('Доп. рукопашные атаки'); end;                   //
if (Perks[86]) and (PCa[86]=0) then begin PerksS:=false; PCa[86]+=1; Memo3.Lines.Add('Бонус скорости'); end;                   //
if (Perks[87]) and (PCa[87]=0) then begin PerksS:=false; PCa[87]+=1; Memo3.Lines.Add('Бесшуный бег'); end;                   //
if (Perks[88]) and (PCa[88]=0) then begin PerksS:=false; PCa[88]+=1; Memo3.Lines.Add('Дробила'); AnCr+=10; end;         //
if (Perks[89]) and (PCa[89]=0) then begin PerksS:=false; PCa[89]+=1; Memo3.Lines.Add('Снайпер'); CC+=40; end;           //
if (Perks[90]) and (PCa[90]=0) then begin PerksS:=false; PCa[90]+=1; Memo3.Lines.Add('Сила жизни'); HP+=60; end;
if (Perks[91]) and (PCa[91]=0) then begin PerksS:=false; PCa[91]+=1; Memo3.Lines.Add('Концентрация'); end;                   //
if (Perks[92]) and (PCa[92]=0) then begin PerksS:=false; PCa[92]+=1; Memo3.Lines.Add('Авторитет'); end;                   //
if (Perks[93]) and (PCa[93]=0) then begin PerksS:=false; PCa[93]+=1; Memo3.Lines.Add('Неудержимый'); MP+=(DX/2)-1 end;      //
if (Perks[94]) and (PCa[94]=0) then begin PerksS:=false; PCa[94]+=1; Memo3.Lines.Add('Терминатор'); AnCr:=(ST+EN)*5; if Perks[88] then AnCr+=10
else if Perks[83] then AnCr+=20; end;                                                                 //
if (Perks[95]) and (PCa[95]=0) then begin PerksS:=false; PCa[95]+=1; Memo3.Lines.Add('Анатомия жизни'); Doc+=20; end;          //
if (Perks[96]) and (PCa[96]=0) then begin PerksS:=false; PCa[96]+=1; Memo3.Lines.Add('Военврач'); end;                   //
if (Perks[97]) and (PCa[97]=0) then begin PerksS:=false; PCa[97]+=1; Memo3.Lines.Add('Офицер'); HP+=30; end;           //
if (Perks[98]) and (PCa[98]=0) then begin PerksS:=false; PCa[98]+=1; Memo3.Lines.Add('Критическое мышление'); end;                   //
if (Perks[99]) and (PCa[99]=0) then begin PerksS:=false; PCa[99]+=1; Memo3.Lines.Add('Реаниматор'); end;                   //
if (Perks[100]) and (PCa[100]=0) then begin PerksS:=false; PCa[100]+=1; Memo3.Lines.Add('Кабан'); end;                //
if (Perks[101]) and (PCa[101]=0) then begin PerksS:=false; PCa[101]+=1; Memo3.Lines.Add('Быстрая реакция(2)'); PH+=4; end;         //
if (Perks[102]) and (PCa[102]=0) then begin PerksS:=false; PCa[102]+=1; Memo3.Lines.Add('Самоучка(2)'); end;                //
if (Perks[103]) and (PCa[103]=0) then begin PerksS:=false; PCa[103]+=1; Memo3.Lines.Add('Самоучка(3)'); end;                //
if (Perks[104]) and (PCa[104]=0) then begin PerksS:=false; PCa[104]+=1; Memo3.Lines.Add('Репликант'); end;                //
if (Perks[105]) and (PCa[105]=0) then begin PerksS:=false; PCa[105]+=1; Memo3.Lines.Add('Бывалый'); LiW+=7; EnW+=7; HeW+=7; end;
if (Perks[106]) and (PCa[106]=0) then begin PerksS:=false; PCa[106]+=1; Memo3.Lines.Add('Доп. рукопаш. повр.'); HD+=3; end;
if (Perks[107]) and (PCa[107]=0) then begin PerksS:=false; PCa[107]+=1; Memo3.Lines.Add('Доп. рукопаш. повр.(2)'); HD+=3; end;
if (Perks[108]) and (PCa[108]=0) then begin PerksS:=false; PCa[108]+=1; Memo3.Lines.Add('Доп. рукопаш. повр.(3)'); HD+=3; end;
if (Perks[109]) and (PCa[109]=0) then begin PerksS:=false; PCa[109]+=1; Memo3.Lines.Add('Устойчивость к радиации'); RR+=10; end;
if (Perks[110]) and (PCa[110]=0) then begin PerksS:=false; PCa[110]+=1; Memo3.Lines.Add('Устойчивость к радиации(2)'); RR+=10; end;
if (Perks[111]) and (PCa[111]=0) then begin PerksS:=false; PCa[111]+=1; Memo3.Lines.Add('Исследователь'); Str+=10; end;
if (Perks[112]) and (PCa[112]=0) then begin PerksS:=false; PCa[112]+=1; Memo3.Lines.Add('Исследователь(2)'); Str+=10; end;
if (Perks[113]) and (PCa[113]=0) then begin PerksS:=false; PCa[113]+=1; Memo3.Lines.Add('Исследователь(3)'); Str+=10; end;
if (Perks[114]) and (PCa[114]=0) then begin PerksS:=false; PCa[114]+=1; Memo3.Lines.Add('Торговля'); end;                //
if (Perks[115]) and (PCa[115]=0) then begin PerksS:=false; PCa[115]+=1; Memo3.Lines.Add('Змееглот'); RP+=10; end;
if (Perks[116]) and (PCa[116]=0) then begin PerksS:=false; PCa[116]+=1; Memo3.Lines.Add('Змееглот(2)'); RP+=10; end;
if (Perks[117]) and (PCa[117]=0) then begin PerksS:=false; PCa[117]+=1; Memo3.Lines.Add('Болтливость'); Cha+=10; end;
if (Perks[118]) and (PCa[118]=0) then begin PerksS:=false; PCa[118]+=1; Memo3.Lines.Add('Карманник'); end;                //
if (Perks[119]) and (PCa[119]=0) then begin PerksS:=false; PCa[119]+=1; Memo3.Lines.Add('Скаут'); end;                //
if (Perks[120]) and (PCa[120]=0) then begin PerksS:=false; PCa[120]+=1; Memo3.Lines.Add('Рейнджер'); Str+=15; end;       //
if (Perks[121]) and (PCa[121]=0) then begin PerksS:=false; PCa[121]+=1; Memo3.Lines.Add('Зарядка'); HP+=5; end;
if (Perks[122]) and (PCa[122]=0) then begin PerksS:=false; PCa[122]+=1; Memo3.Lines.Add('Закалка'); HL+=6; end;
if (Perks[123]) and (PCa[123]=0) then begin PerksS:=false; PCa[123]+=1; Memo3.Lines.Add('Эксперт-подрывник'); end;                //
if (Perks[124]) and (PCa[124]=0) then begin PerksS:=false; PCa[124]+=1; Memo3.Lines.Add('Безвредность'); Thin+=40; end;
if (Perks[125]) and (PCa[125]=0) then begin PerksS:=false; PCa[125]+=1; Memo3.Lines.Add('Специалист'); TSP+=1; end;
if (Perks[126]) and (PCa[126]=0) then begin PerksS:=false; PCa[126]+=1; Memo3.Lines.Add('Специалист(2)'); TSP+=1; end;
if (Perks[127]) and (PCa[127]=0) then begin PerksS:=false; PCa[127]+=1; Memo3.Lines.Add('Специалист(3)'); TSP+=1; end;
if (Perks[128]) and (PCa[128]=0) then begin PerksS:=false; PCa[128]+=1; Memo3.Lines.Add('Специалист(4)'); TSP+=1; end;
if (Perks[129]) and (PCa[129]=0) then begin PerksS:=false; PCa[129]+=1; Memo3.Lines.Add('Специалист(5)'); TSP+=1; end;
if (Perks[130]) and (PCa[130]=0) then begin PerksS:=false; PCa[130]+=1; Memo3.Lines.Add('Специалист(6)'); TSP+=1; end;
if (Perks[131]) and (PCa[131]=0) then begin PerksS:=false; PCa[131]+=1; Memo3.Lines.Add('Специалист(7)'); TSP+=1; end;
if (Perks[132]) and (PCa[132]=0) then begin PerksS:=false; PCa[132]+=1; Memo3.Lines.Add('Специалист(8)'); TSP+=1; end;
if (Perks[133]) and (PCa[133]=0) then begin PerksS:=false; PCa[133]+=1; Memo3.Lines.Add('Специалист(9)'); TSP+=1; end;
if (Perks[134]) and (PCa[134]=0) then begin PerksS:=false; PCa[134]+=1; Memo3.Lines.Add('Специалист(10)'); TSP+=1; end;
if (Perks[135]) and (PCa[135]=0) then begin PerksS:=false; PCa[135]+=1; Memo3.Lines.Add('Специалист(11)'); TSP+=1; end;
if (Perks[136]) and (PCa[136]=0) then begin PerksS:=false; PCa[136]+=1; Memo3.Lines.Add('Специалист(12)'); TSP+=1; end;
if (Perks[137]) and (PCa[137]=0) then begin PerksS:=false; PCa[137]+=1; Memo3.Lines.Add('Специалист(13)'); TSP+=1; end;
if (Perks[138]) and (PCa[138]=0) then begin PerksS:=false; PCa[138]+=1; Memo3.Lines.Add('Специалист(14)'); TSP+=1; end;
if (Perks[139]) and (PCa[139]=0) then begin PerksS:=false; PCa[139]+=1; Memo3.Lines.Add('Специалист(15)'); TSP+=1; end;
if (Perks[140]) and (PCa[140]=0) then begin PerksS:=false; PCa[140]+=1; Memo3.Lines.Add('Привлекательность'); end;                //
if (Perks[141]) and (PCa[141]=0) then begin PerksS:=false; PCa[141]+=1; Memo3.Lines.Add('Негоциант'); Cha+=20; Tra+=20; end;
if (Perks[142]) and (PCa[142]=0) then begin PerksS:=false; PCa[142]+=1; Memo3.Lines.Add('Запаковка'); LC+=22; end;
if (Perks[143]) and (PCa[143]=0) then begin PerksS:=false; PCa[143]+=1; Memo3.Lines.Add('Продажа'); Tra+=40; end;
if (Perks[144]) and (PCa[144]=0) then begin PerksS:=false; PCa[144]+=1; Memo3.Lines.Add('Карман'); LC+=1; end;
if (Perks[145]) and (PCa[145]=0) then begin PerksS:=false; PCa[145]+=1; Memo3.Lines.Add('Карман(2)'); LC+=1; end;
if (Perks[146]) and (PCa[146]=0) then begin PerksS:=false; PCa[146]+=1; Memo3.Lines.Add('Карман(3)'); LC+=1; end;
if (Perks[147]) and (PCa[147]=0) then begin PerksS:=false; PCa[147]+=1; Memo3.Lines.Add('Карман(4)'); LC+=1; end;
if (Perks[148]) and (PCa[148]=0) then begin PerksS:=false; PCa[148]+=1; Memo3.Lines.Add('Карман(5)'); LC+=1; end;
if (Perks[149]) and (PCa[149]=0) then begin PerksS:=false; PCa[149]+=1; Memo3.Lines.Add('Карман(6)'); LC+=1; end;
if (Perks[150]) and (PCa[150]=0) then begin PerksS:=false; PCa[150]+=1; Memo3.Lines.Add('Карман(7)'); LC+=1; end;
if (Perks[151]) and (PCa[151]=0) then begin PerksS:=false; PCa[151]+=1; Memo3.Lines.Add('Карман(8)'); LC+=1; end;
if (Perks[152]) and (PCa[152]=0) then begin PerksS:=false; PCa[152]+=1; Memo3.Lines.Add('Карман(9)'); LC+=1; end;
if (Perks[153]) and (PCa[153]=0) then begin PerksS:=false; PCa[153]+=1; Memo3.Lines.Add('Карман(10)'); LC+=1; end;
if (Perks[154]) and (PCa[154]=0) then begin PerksS:=false; PCa[154]+=1; Memo3.Lines.Add('Карман(11)'); LC+=1; end;
if (Perks[155]) and (PCa[155]=0) then begin PerksS:=false; PCa[155]+=1; Memo3.Lines.Add('Карман(12)'); LC+=1; end;
if (Perks[156]) and (PCa[156]=0) then begin PerksS:=false; PCa[156]+=1; Memo3.Lines.Add('Карман(13)'); LC+=1; end;
if (Perks[157]) and (PCa[157]=0) then begin PerksS:=false; PCa[157]+=1; Memo3.Lines.Add('Карман(14)'); LC+=1; end;
if (Perks[158]) and (PCa[158]=0) then begin PerksS:=false; PCa[158]+=1; Memo3.Lines.Add('Карман(15)'); LC+=1; end;
if (Perks[159]) and (PCa[159]=0) then begin PerksS:=false; PCa[159]+=1; Memo3.Lines.Add('Золотые руки'); end;               //
end;
BuildRefresh;
end;

procedure TForm2.Button19Click(Sender: TObject); // Вывод формы перков
begin
  form3.Show;
  form2.Enabled:=false;
end;

// Кнопки навыков

procedure TForm2.UpDown1Click(Sender: TObject; Button: TUDBtnType); // +/- Лёгкое оружие
label en,eb;
begin
if LiW=LiWHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if LiW<=100 then TSP+=1;
if (LiW>=101) and (LiW<=125) then TSP+=2;
if (LiW>=126) and (LiW<=150) then TSP+=3;
if (LiW>=151) and (LiW<=175) then TSP+=4;
if (LiW>=176) and (LiW<=199) then TSP+=5;
if (LiW>=200) and (LiW<=300) then TSP+=6;
if liw1 then begin liw-=1; liw1:=false; goto en; end;
if SLiW then LiW-=2 else LiW-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if LiW=300 then goto eb;
if LiW<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (LiW>=101) and (LiW<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (LiW>=126) and (LiW<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (LiW>=151) and (LiW<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (LiW>=176) and (LiW<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (LiW>=200) and (LiW<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Sliw) and (liw=299) then begin liw1:=true; liw+=1; goto eb; end;
if SLiW then LiW+=2 else LiW+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown2Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if HeW=HeWHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if HeW<=100 then TSP+=1;
if (HeW>=101) and (HeW<=125) then TSP+=2;
if (HeW>=126) and (HeW<=150) then TSP+=3;
if (HeW>=151) and (HeW<=175) then TSP+=4;
if (HeW>=176) and (HeW<=199) then TSP+=5;
if (HeW>=200) and (HeW<=300) then TSP+=6;
if hew1 then begin hew-=1; hew1:=false; goto en; end;
if SHeW then HeW-=2 else HeW-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if HeW=300 then goto eb;
if HeW<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (HeW>=101) and (HeW<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (HeW>=126) and (HeW<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (HeW>=151) and (HeW<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (HeW>=176) and (HeW<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (HeW>=200) and (HeW<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Shew) and (hew=299) then begin hew1:=true; hew+=1; goto eb; end;
if SHeW then HeW+=2 else HeW+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown3Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if EnW=EnWHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if EnW<=100 then TSP+=1;
if (EnW>=101) and (EnW<=125) then TSP+=2;
if (EnW>=126) and (EnW<=150) then TSP+=3;
if (EnW>=151) and (EnW<=175) then TSP+=4;
if (EnW>=176) and (EnW<=199) then TSP+=5;
if (EnW>=200) and (EnW<=300) then TSP+=6;
if enw1 then begin enw-=1; enw1:=false; goto en; end;
if SEnW then EnW-=2 else EnW-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if EnW=300 then goto eb;
if EnW<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (EnW>=101) and (EnW<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (EnW>=126) and (EnW<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (EnW>=151) and (EnW<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (EnW>=176) and (EnW<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (EnW>=200) and (EnW<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Senw) and (enw=299) then begin enw1:=true; enw+=1; goto eb; end;
if SEnW then EnW+=2 else EnW+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown4Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Pun=PunHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Pun<=100 then TSP+=1;
if (Pun>=101) and (Pun<=125) then TSP+=2;
if (Pun>=126) and (Pun<=150) then TSP+=3;
if (Pun>=151) and (Pun<=175) then TSP+=4;
if (Pun>=176) and (Pun<=199) then TSP+=5;
if (Pun>=200) and (Pun<=300) then TSP+=6;
if pun1 then begin pun-=1; pun1:=false; goto en; end;
if SPun then Pun-=2 else Pun-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Pun=300 then goto eb;
if Pun<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Pun>=101) and (Pun<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Pun>=126) and (Pun<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Pun>=151) and (Pun<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Pun>=176) and (Pun<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Pun>=200) and (Pun<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Spun) and (pun=299) then begin pun1:=true; pun+=1; goto eb; end;
if SPun then Pun+=2 else Pun+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown5Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if CoW=CoWHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if CoW<=100 then TSP+=1;
if (CoW>=101) and (CoW<=125) then TSP+=2;
if (CoW>=126) and (CoW<=150) then TSP+=3;
if (CoW>=151) and (CoW<=175) then TSP+=4;
if (CoW>=176) and (CoW<=199) then TSP+=5;
if (CoW>=200) and (CoW<=300) then TSP+=6;
if cow1 then begin cow-=1; cow1:=false; goto en; end;
if SCoW then CoW-=2 else CoW-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if CoW=300 then goto eb;
if CoW<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (CoW>=101) and (CoW<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (CoW>=126) and (CoW<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (CoW>=151) and (CoW<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (CoW>=176) and (CoW<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (CoW>=200) and (CoW<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Scow) and (cow=299) then begin cow1:=true; cow+=1; goto eb; end;
if SCoW then CoW+=2 else CoW+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown6Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if ThW=ThWHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if ThW<=100 then TSP+=1;
if (ThW>=101) and (ThW<=125) then TSP+=2;
if (ThW>=126) and (ThW<=150) then TSP+=3;
if (ThW>=151) and (ThW<=175) then TSP+=4;
if (ThW>=176) and (ThW<=199) then TSP+=5;
if (ThW>=200) and (ThW<=300) then TSP+=6;
if thw1 then begin thw-=1; thw1:=false; goto en; end;
if SThW then ThW-=2 else ThW-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if ThW=300 then goto eb;
if ThW<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (ThW>=101) and (ThW<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (ThW>=126) and (ThW<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (ThW>=151) and (ThW<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (ThW>=176) and (ThW<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (ThW>=200) and (ThW<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Sthw) and (thw=299) then begin thw1:=true; thw+=1; goto eb; end;
if SThW then ThW+=2 else ThW+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown7Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Med=MedHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Med<=100 then TSP+=1;
if (Med>=101) and (Med<=125) then TSP+=2;
if (Med>=126) and (Med<=150) then TSP+=3;
if (Med>=151) and (Med<=175) then TSP+=4;
if (Med>=176) and (Med<=199) then TSP+=5;
if (Med>=200) and (Med<=300) then TSP+=6;
if med1 then begin med-=1; med1:=false; goto en; end;
if SMed then Med-=2 else Med-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Med=300 then goto eb;
if Med<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Med>=101) and (Med<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Med>=126) and (Med<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Med>=151) and (Med<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Med>=176) and (Med<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Med>=200) and (Med<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Smed) and (med=299) then begin med1:=true; med+=1; goto eb; end;
if SMed then Med+=2 else Med+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown8Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Doc=DocHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Doc<=100 then TSP+=1;
if (Doc>=101) and (Doc<=125) then TSP+=2;
if (Doc>=126) and (Doc<=150) then TSP+=3;
if (Doc>=151) and (Doc<=175) then TSP+=4;
if (Doc>=176) and (Doc<=199) then TSP+=5;
if (Doc>=200) and (Doc<=300) then TSP+=6;
if doc1 then begin doc-=1; doc1:=false; goto en; end;
if SDoc then Doc-=2 else Doc-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Doc=300 then goto eb;
if Doc<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Doc>=101) and (Doc<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Doc>=126) and (Doc<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Doc>=151) and (Doc<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Doc>=176) and (Doc<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Doc>=200) and (Doc<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Sdoc) and (doc=299) then begin doc1:=true; doc+=1; goto eb; end;
if SDoc then Doc+=2 else Doc+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown9Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Sne=SneHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Sne<=100 then TSP+=1;
if (Sne>=101) and (Sne<=125) then TSP+=2;
if (Sne>=126) and (Sne<=150) then TSP+=3;
if (Sne>=151) and (Sne<=175) then TSP+=4;
if (Sne>=176) and (Sne<=199) then TSP+=5;
if (Sne>=200) and (Sne<=300) then TSP+=6;
if sne1 then begin sne-=1; sne1:=false; goto en; end;
if SSne then Sne-=2 else Sne-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Sne=300 then goto eb;
if Sne<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Sne>=101) and (Sne<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Sne>=126) and (Sne<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Sne>=151) and (Sne<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Sne>=176) and (Sne<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Sne>=200) and (Sne<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Ssne) and (sne=299) then begin sne1:=true; sne+=1; goto eb; end;
if SSne then Sne+=2 else Sne+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown10Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Bre=BreHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Bre<=100 then TSP+=1;
if (Bre>=101) and (Bre<=125) then TSP+=2;
if (Bre>=126) and (Bre<=150) then TSP+=3;
if (Bre>=151) and (Bre<=175) then TSP+=4;
if (Bre>=176) and (Bre<=199) then TSP+=5;
if (Bre>=200) and (Bre<=300) then TSP+=6;
if bre1 then begin bre-=1; bre1:=false; goto en; end;
if SBre then Bre-=2 else Bre-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Bre=300 then goto eb;
if Bre<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Bre>=101) and (Bre<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Bre>=126) and (Bre<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Bre>=151) and (Bre<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Bre>=176) and (Bre<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Bre>=200) and (Bre<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Sbre) and (bre=299) then begin bre1:=true; bre+=1; goto eb; end;
if SBre then Bre+=2 else Bre+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown11Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Thin=ThinHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Thin<=100 then TSP+=1;
if (Thin>=101) and (Thin<=125) then TSP+=2;
if (Thin>=126) and (Thin<=150) then TSP+=3;
if (Thin>=151) and (Thin<=175) then TSP+=4;
if (Thin>=176) and (Thin<=199) then TSP+=5;
if (Thin>=200) and (Thin<=300) then TSP+=6;
if thin1 then begin thin-=1; thin1:=false; goto en; end;
if SThin then Thin-=2 else Thin-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Thin=300 then goto eb;
if Thin<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Thin>=101) and (Thin<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Thin>=126) and (Thin<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Thin>=151) and (Thin<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Thin>=176) and (Thin<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Thin>=200) and (Thin<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Sthin) and (thin=299) then begin thin1:=true; thin+=1; goto eb; end;
if SThin then Thin+=2 else Thin+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown12Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Trap=TrapHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Trap<=100 then TSP+=1;
if (Trap>=101) and (Trap<=125) then TSP+=2;
if (Trap>=126) and (Trap<=150) then TSP+=3;
if (Trap>=151) and (Trap<=175) then TSP+=4;
if (Trap>=176) and (Trap<=199) then TSP+=5;
if (Trap>=200) and (Trap<=300) then TSP+=6;
if trap1 then begin trap-=1; trap1:=false; goto en; end;
if STrap then Trap-=2 else Trap-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Trap=300 then goto eb;
if Trap<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Trap>=101) and (Trap<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Trap>=126) and (Trap<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Trap>=151) and (Trap<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Trap>=176) and (Trap<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Trap>=200) and (Trap<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Strap) and (trap=299) then begin trap1:=true; trap+=1; goto eb; end;
if STrap then Trap+=2 else Trap+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown13Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Sci=SciHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Sci<=100 then TSP+=1;
if (Sci>=101) and (Sci<=125) then TSP+=2;
if (Sci>=126) and (Sci<=150) then TSP+=3;
if (Sci>=151) and (Sci<=175) then TSP+=4;
if (Sci>=176) and (Sci<=199) then TSP+=5;
if (Sci>=200) and (Sci<=300) then TSP+=6;
if sci1 then begin sci-=1; sci1:=false; goto en; end;
if SSci then Sci-=2 else Sci-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Sci=300 then goto eb;
if Sci<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Sci>=101) and (Sci<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Sci>=126) and (Sci<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Sci>=151) and (Sci<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Sci>=176) and (Sci<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Sci>=200) and (Sci<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Ssci) and (sci=299) then begin sci1:=true; sci+=1; goto eb; end;
if SSci then Sci+=2 else Sci+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown14Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Fix=FixHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Fix<=100 then TSP+=1;
if (Fix>=101) and (Fix<=125) then TSP+=2;
if (Fix>=126) and (Fix<=150) then TSP+=3;
if (Fix>=151) and (Fix<=175) then TSP+=4;
if (Fix>=176) and (Fix<=199) then TSP+=5;
if (Fix>=200) and (Fix<=300) then TSP+=6;
if fix1 then begin fix-=1; fix1:=false; goto en; end;
if SFix then Fix-=2 else Fix-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Fix=300 then goto eb;
if Fix<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Fix>=101) and (Fix<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Fix>=126) and (Fix<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Fix>=151) and (Fix<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Fix>=176) and (Fix<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Fix>=200) and (Fix<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Sfix) and (fix=299) then begin fix1:=true; fix+=1; goto eb; end;
if SFix then Fix+=2 else Fix+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown15Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Cha=ChaHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Cha<=100 then TSP+=1;
if (Cha>=101) and (Cha<=125) then TSP+=2;
if (Cha>=126) and (Cha<=150) then TSP+=3;
if (Cha>=151) and (Cha<=175) then TSP+=4;
if (Cha>=176) and (Cha<=199) then TSP+=5;
if (Cha>=200) and (Cha<=300) then TSP+=6;
if cha1 then begin Cha-=1; cha1:=false; goto en; end;
if SCha then Cha-=2 else Cha-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Cha=300 then goto eb;
if Cha<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Cha>=101) and (Cha<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Cha>=126) and (Cha<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Cha>=151) and (Cha<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Cha>=176) and (Cha<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Cha>=200) and (Cha<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (SCha) and (Cha=299) then begin cha1:=true; Cha+=1; goto eb; end;
if SCha then Cha+=2 else Cha+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown16Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Tra=TraHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Tra<=100 then TSP+=1;
if (Tra>=101) and (Tra<=125) then TSP+=2;
if (Tra>=126) and (Tra<=150) then TSP+=3;
if (Tra>=151) and (Tra<=175) then TSP+=4;
if (Tra>=176) and (Tra<=199) then TSP+=5;
if (Tra>=200) and (Tra<=300) then TSP+=6;
if tra1 then begin tra-=1; tra1:=false; goto en; end;
if STra then Tra-=2 else Tra-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Tra=300 then goto eb;
if Tra<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Tra>=101) and (Tra<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Tra>=126) and (Tra<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Tra>=151) and (Tra<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Tra>=176) and (Tra<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Tra>=200) and (Tra<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Stra) and (tra=299) then begin tra1:=true; tra+=1; goto eb; end;
if STra then Tra+=2 else Tra+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown17Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Atl=AtlHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Atl<=100 then TSP+=1;
if (Atl>=101) and (Atl<=125) then TSP+=2;
if (Atl>=126) and (Atl<=150) then TSP+=3;
if (Atl>=151) and (Atl<=175) then TSP+=4;
if (Atl>=176) and (Atl<=199) then TSP+=5;
if (Atl>=200) and (Atl<=300) then TSP+=6;
if atl1 then begin atl-=1; atl1:=false; goto en; end;
if SAtl then Atl-=2 else Atl-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Atl=300 then goto eb;
if Atl<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Atl>=101) and (Atl<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Atl>=126) and (Atl<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Atl>=151) and (Atl<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Atl>=176) and (Atl<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Atl>=200) and (Atl<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Satl) and (atl=299) then begin atl1:=true; atl+=1; goto eb; end;
if SAtl then Atl+=2 else Atl+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.UpDown18Click(Sender: TObject; Button: TUDBtnType);
label en,eb;
begin
if Str=StrHis[LV] then goto en; // Запрет уменьшения навыка, если уровень меняется
if (TSP>=0) and (button = btPrev) then  // +
begin
if Str<=100 then TSP+=1;
if (Str>=101) and (Str<=125) then TSP+=2;
if (Str>=126) and (Str<=150) then TSP+=3;
if (Str>=151) and (Str<=175) then TSP+=4;
if (Str>=176) and (Str<=199) then TSP+=5;
if (Str>=200) and (Str<=300) then TSP+=6;
if str1 then begin str-=1; str1:=false; goto en; end;
if SStr then Str-=2 else Str-=1;
end;
en:if (TSP>0) and (button = btNext) then // -
begin
if Str=300 then goto eb;
if Str<=100 then if TSP>=1 then TSP-=1 else goto eb;
if (Str>=101) and (Str<=125) then if TSP>=2 then TSP-=2 else goto eb;
if (Str>=126) and (Str<=150) then if TSP>=3 then TSP-=3 else goto eb;
if (Str>=151) and (Str<=175) then if TSP>=4 then TSP-=4 else goto eb;
if (Str>=176) and (Str<=199) then if TSP>=5 then TSP-=5 else goto eb;
if (Str>=200) and (Str<=300) then if TSP>=6 then TSP-=6 else goto eb;
if (Sstr) and (str=299) then begin str1:=true; str+=1; goto eb; end;
if SStr then Str+=2 else Str+=1;
end;
eb:BuildRefresh;
end;

procedure TForm2.Button18Click(Sender: TObject);
begin
form2.Enabled:=false;
form8.Show;
end;

end.

