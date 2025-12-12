unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls, unit2,
  RTTICtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    Label77: TLabel;
    Memo1: TMemo;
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
    CheckGroup2: TCheckGroup;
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
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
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
    Label8: TLabel;
    Label9: TLabel;
    Memo2: TMemo;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure Button13Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button15Click(Sender: TObject);
    procedure Button16Click(Sender: TObject);
    procedure Button17Click(Sender: TObject);
    procedure Button18Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure CheckGroup1ItemClick(Sender: TObject; Index: byte);
    procedure CheckGroup2ItemClick(Sender: TObject; Index: byte);
    procedure FormCreate(Sender: TObject);
    procedure Label10Click(Sender: TObject);
    procedure Label11Click(Sender: TObject);
    procedure Label12Click(Sender: TObject);
    procedure Label13Click(Sender: TObject);
    procedure Label14Click(Sender: TObject);
    procedure Label15Click(Sender: TObject);
    procedure Label16Click(Sender: TObject);
    procedure Label17Click(Sender: TObject);
    procedure Label18Click(Sender: TObject);
    procedure Label19Click(Sender: TObject);
    procedure Label1Click(Sender: TObject);
    procedure Label2Click(Sender: TObject);
    procedure Label3Click(Sender: TObject);
    procedure Label4Click(Sender: TObject);
    procedure Label5Click(Sender: TObject);
    procedure Label64Click(Sender: TObject);
    procedure Label6Click(Sender: TObject);
    procedure Label75Click(Sender: TObject);
    procedure Label7Click(Sender: TObject);
    procedure Label8Click(Sender: TObject);
    procedure Label9Click(Sender: TObject);
  private

  public

  end;


var SST, ST, PR, EN, CH, IL, DX, LU : byte; //Основные характеристики
  P : byte; //Очки распределения
  FaM, Cru, SkB, OnH, Acc, Cam, Thi, FaS, Man, EvE, GoS, Che, Sta, FrB, Ski, Imp :boolean; //Трейты
  tc : byte; // Счётчик трейтов
  LiW, HeW, EnW, Pun, CoW, ThW, Med, Doc, Sne, Bre, Thin, Trap, Sci, Fix, Cha, Tra, Atl, Str :smallint; //Навыки
  SLiW, SHeW, SEnW, SPun, SCoW, SThW, SMed, SDoc, SSne, SBre, SThin, STrap, SSci, SFix, SCha, STra, SAtl, SStr : boolean; //Показывает, голубой ли навык, или нет
  S : byte; //Спец. навыки
  GDod, GHP, AnCr, NoFu, NoPr, LaFu, LaPr, FiFu, FiPr, PlFu, PlPr, ExFu, ExPr, ElFu, ElPr : byte; //Антикрит, Уворот, Сопротивляемость урону
  HP, SP, SP30 : word; //ХП и Очки навыков
  AC, HD, SR, PH, CC : byte;  //Показатели из второго поля
  Dod, RR, RP, HL, LC, MP : single;
  k, z:byte;
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

function LabelShow:boolean;
begin
Form1.label26.Caption:=inttostr(HP); // Блок с хп и прочим
Form1.label49.Caption:=inttostr(Trunc(Dod))+'%';
Form1.label50.Caption:=inttostr(AnCr)+'%';
Form1.label51.Caption:=inttostr(NoFu);
Form1.label52.Caption:=inttostr(LaFu);
Form1.label53.Caption:=inttostr(FiFu);
Form1.label54.Caption:=inttostr(PlFu);
Form1.label55.Caption:=inttostr(ExFu);
Form1.label56.Caption:=inttostr(ElFu);
Form1.label58.Caption:=inttostr(NoPr)+'%';
Form1.label59.Caption:=inttostr(LaPr)+'%';
Form1.label60.Caption:=inttostr(FiPr)+'%';
Form1.label61.Caption:=inttostr(PlPr)+'%';
Form1.label62.Caption:=inttostr(ExPr)+'%';
Form1.label63.Caption:=inttostr(ElPr)+'%';
Form1.label74.Caption:=inttostr(AC); // Блок с ОД и прочим
Form1.label73.Caption:=inttostr(Trunc(MP));
Form1.label72.Caption:=inttostr(Trunc(LC));
Form1.label71.Caption:=inttostr(HD);
Form1.label70.Caption:=inttostr(SR);
Form1.label69.Caption:=floattostr(RP);
Form1.label68.Caption:=floattostr(RR);
Form1.label67.Caption:=inttostr(PH);
Form1.label65.Caption:=inttostr(Trunc(HL));
Form1.label66.Caption:=inttostr(CC)+'%';
form1.Edit1.text:=inttostr(ST); // Основные характеристики
form1.Edit2.text:=inttostr(PR);
form1.Edit3.text:=inttostr(EN);
form1.Edit4.text:=inttostr(IL);
form1.Edit5.text:=inttostr(CH);
form1.Edit6.text:=inttostr(DX);
form1.Edit7.text:=inttostr(LU);
form1.Edit9.text:=inttostr(P);
form1.label30.Caption:=inttostr(LiW)+'%';  // Навыки
form1.label31.Caption:=inttostr(HeW)+'%';
form1.label32.Caption:=inttostr(EnW)+'%';
form1.label33.Caption:=inttostr(Pun)+'%';
form1.label34.Caption:=inttostr(CoW)+'%';
form1.label35.Caption:=inttostr(ThW)+'%';
form1.label36.Caption:=inttostr(Med)+'%';
form1.label37.Caption:=inttostr(Doc)+'%';
form1.label38.Caption:=inttostr(Sne)+'%';
form1.label39.Caption:=inttostr(Bre)+'%';
form1.label40.Caption:=inttostr(Thin)+'%';
form1.label41.Caption:=inttostr(Trap)+'%';
form1.label42.Caption:=inttostr(Sci)+'%';
form1.label43.Caption:=inttostr(Fix)+'%';
form1.label44.Caption:=inttostr(Cha)+'%';
form1.label45.Caption:=inttostr(Tra)+'%';
form1.label46.Caption:=inttostr(Atl)+'%';
form1.label47.Caption:=inttostr(Str)+'%';
form1.edit8.Text:=inttostr(S);
form1.Label27.Caption:=inttostr(SP);  // Свободный блок(не заполнен)
form1.label77.caption:=inttostr(SP30);
end;

function LabelRefresh:boolean;
begin
if GoS then HP:=(EN*7)+(sqr(CH)*2) // ХП
 else HP:=150+(ST*3)+(EN*10)+(DX*2);
Dod:=0; // Уклонение
AnCr:=ST*2; // Антикрит
if Cam then AC:=0 else AC:=DX; // Класс брони
MP:=7+DX/3; // Очки действий
if SkB then LC:=(25+ST*15)*0.453 else // Грузоподъёмность
LC:=(25+ST*25)*0.453;
if ST > 6 then HD:=ST-5 else HD:=1; // Рукопашные повреждения
SR:=20+PR*3; // Радиус обзора
RP:=EN*5; // Устойчивость к яду
RR:=EN*2; // Устойчивость к радиации
PH:=PR*2; // Порядок хода
HL:=CH*1.5; // Уровень лечения
CC:=LU; // Шанс крита
SP:=5+IL*2; // Очки навыков
if Imp then SP:=5+IL*2-3;
if Ski then SP:=5+IL*2+3;
if (Ski) and (Imp) then SP:=5+IL*2;
SP30:=SP*27; // ОН к 30 уровню
LiW:=DX*3+LU; // Легкач
HeW:=DX*2+LU; // Тяж
EnW:=DX*2+LU; // Энергет
Pun:=30+ST*2+DX*2+LU; // Рукопашка
CoW:=20+ST*2+DX*2+LU; // Холод
ThW:=DX*4+LU; // Метла
Med:=PR*2+IL*2+LU; // Санитар
Doc:=5+PR+IL+LU; // Доктор
Sne:=5+DX*3+LU; // Сник
Bre:=5+PR+DX+LU*2; // Взлом
Thin:=DX*3+LU; // Воровство
Trap:=9+PR+DX+LU; // Ловушки
Sci:=IL*3+LU; // Наука
Fix:=5+IL*2+LU; // Рем
Cha:=CH*5+LU; // Краснуха
Tra:=CH*4+LU; // Торговля
Atl:=LU-1; // Атлетизм
Str:=EN*2+IL*2+LU; // Скит
if FaM then begin
HL:=CH*1.5+CH*2; RP:=RP/2; RR:=RR/2; end;
if Cru then begin
HD+=25; MP-=1; end;
if SkB then Dod+=5;
if Acc then CC+=10;
if Cam then AC:=0;
if Man then Atl+=125;
if GoS then begin
Med+=25; Doc+=25; Cha+=25; Tra+=25; LiW-=15; HeW-=15; EnW-=15; Pun-=15; ThW-=15; CoW-=15; Dod:=Dod/2; end;
if Sta then CC:=0;
if FrB then LC+=50;
if Ski then begin
CC+=15; AnCr+=25; end;
if Imp then begin
MP+=1; ThW+=20; end;
if SLiW then LiW+=20;
if SHeW then HeW+=20;
if SEnW then EnW+=20;
if SPun then Pun+=20;
if SCoW then CoW+=20;
if SThW then ThW+=20;
if SMed then Med+=20;
if SDoc then Doc+=20;
if SSne then Sne+=20;
if SBre then Bre+=20;
if SThin then Thin+=20;
if STrap then Trap+=20;
if SSci then Sci+=20;
if SFix then Fix+=20;
if SCha then Cha+=20;
if STra then Tra+=20;
if SAtl then Atl+=20;
if SStr then Str+=20;
LabelShow;
end;

//Начальные значения

procedure TForm1.FormCreate(Sender: TObject);
begin
ST:=5; PR:=5; EN:=5; CH:=5; IL:=5; DX:=5; LU:=5; P:=5; S:=3;
LabelRefresh;
end;

//Описания

procedure TForm1.Label17Click(Sender: TObject); // ХП
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Определяет, насколько вы живучи(очевидно)';
Memo1.Lines.Strings[2]:='Формула: 150+СЛ*3+ВН*10+ЛВ*2';
Memo1.Lines.Strings[3]:='Трейт Добродушие: ВН*7+ХР*ХР*2';
end;

procedure TForm1.Label18Click(Sender: TObject); // Уворот
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Шанс пропустить урон';
Memo1.Lines.Strings[2]:='Не зависит от SPECIAL, качается перками и трейтами';
end;

procedure TForm1.Label19Click(Sender: TObject); // Антикрит
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Шанс заблокировать критический удар';
Memo1.Lines.Strings[2]:='Формула: СЛ*2';
end;

procedure TForm1.Label8Click(Sender: TObject); // Класс брони
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='&';
Memo1.Lines.Strings[2]:='Равен Ловкости';
end;

procedure TForm1.Label9Click(Sender: TObject); // Очки Действий
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Важная часть геймплея Requem: определяет, сколько действий';
Memo1.Lines.Strings[2]:='вы можете выполнить';
Memo1.Lines.Strings[3]:='Формула: Целая часть от 7+ЛВ/3';
end;

procedure TForm1.Label10Click(Sender: TObject); // Грузоподъемность
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Сколько кг груза вы перенесёте';
Memo1.Lines.Strings[2]:='Формула: (25+СЛ*25)*0.453';
Memo1.Lines.Strings[3]:='(Перк Жидкое тело): (25*СЛ*15)*0.453';
end;

procedure TForm1.Label11Click(Sender: TObject); // Повреждения в рукопашной
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='?';
Memo1.Lines.Strings[2]:='Добавляется по единице после 6 уровня Силы';
end;

procedure TForm1.Label12Click(Sender: TObject); // Радиус обзора
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Зоркость вашего зрения(в гексах)';
Memo1.Lines.Strings[2]:='Формула: 20+ВС*3';
end;

procedure TForm1.Label13Click(Sender: TObject); // Устойчивость к яду
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='?';
Memo1.Lines.Strings[2]:='Формула: ВН*5';
end;

procedure TForm1.Label14Click(Sender: TObject); // Устойчивость к радиации
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='?';
Memo1.Lines.Strings[2]:='Формула: ВН*2';
end;

procedure TForm1.Label15Click(Sender: TObject); // Порядок хода
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='?';
Memo1.Lines.Strings[2]:='Формула: ВС*2';
end;

procedure TForm1.Label16Click(Sender: TObject); // Уровень лечения
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='?';
Memo1.Lines.Strings[2]:='Формула: ХР*1.5';
end;

procedure TForm1.Label64Click(Sender: TObject); // Шанс крита
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Шанс нанести повышеный урон';
Memo1.Lines.Strings[2]:='Равен Удаче';
end;

procedure TForm1.Label75Click(Sender: TObject); // ОН за уровень
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Ваш потенциал и ваши амбиции по развитию навыков';
Memo1.Lines.Strings[2]:='Формула: 5+ИН*2';
Memo1.Lines.Strings[3]:='(Трейт Импульсивный): 2+ИН*2';
Memo1.Lines.Strings[4]:='(Трейт Умелец): 8+ИН*2';
end;

procedure TForm1.Label1Click(Sender: TObject); // Сила
begin
Memo1.Clear;
Memo1.ScrollBars:=ssAutoVertical;
Memo1.Lines.Strings[1]:='Сила';
Memo1.Lines.Strings[2]:='Влияет на:';
Memo1.Lines.Strings[3]:='Очки Жизни(3 за единицу)';
Memo1.Lines.Strings[4]:='Шанс Антикрита(2% за единицу)';
Memo1.Lines.Strings[5]:='Грузоподъемность(25+25*СЛ)*0.453';
Memo1.Lines.Strings[6]:='Рукопашные повреждения(1 за единицу после 6 очков)';
Memo1.Lines.Strings[7]:='(На 10 СЛ Рукопашные повреждения - 5)';
Memo1.Lines.Strings[8]:='Навыки Рукопашного боя(2), Холодного оружия(2)';
end;

procedure TForm1.Label2Click(Sender: TObject); // Восприятие
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Восприятие';
Memo1.Lines.Strings[2]:='Влияет на:';
Memo1.Lines.Strings[3]:='Радиус обзора(20+ВС*3)';
Memo1.Lines.Strings[4]:='Порядок хода(2 за единицу)';
Memo1.Lines.Strings[5]:='Навык Санитара(2), Доктора(1), Взлома(1) и Ловушек(1)';
end;

procedure TForm1.Label3Click(Sender: TObject); // Выносливость
begin
Memo1.Clear;
Memo1.ScrollBars:=ssAutoVertical;
Memo1.Lines.Strings[1]:='Выносливость';
Memo1.Lines.Strings[2]:='Влияет на:';
Memo1.Lines.Strings[3]:='Очки Жизни(10 за единицу)';
Memo1.Lines.Strings[4]:='(7 за единицу при трейте Добродушие)';
Memo1.Lines.Strings[5]:='Устойчивость к яду(5 за единицу)';
Memo1.Lines.Strings[6]:='Устойчивость к радиации(2 за единицу)';
Memo1.Lines.Strings[7]:='Навык Скитальца(2 за единицу)';
end;

procedure TForm1.Label4Click(Sender: TObject); // Харизма
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Харизма';
Memo1.Lines.Strings[2]:='Влияет на:';
Memo1.Lines.Strings[3]:='Очки Жизни при трейте Добродушие(ХР*ХР*2)';
Memo1.Lines.Strings[4]:='Уровень лечения(1.5 за единицу)';
Memo1.Lines.Strings[5]:='Навыки Красноречия(5) и Торговли(4)';
end;

procedure TForm1.Label6Click(Sender: TObject); // Интеллект
begin
Memo1.Clear;
Memo1.ScrollBars:=ssAutoVertical;
Memo1.Lines.Strings[1]:='Интеллект';
Memo1.Lines.Strings[2]:='Влияет на:';
Memo1.Lines.Strings[3]:='Очки навыков за уровень(5+ИН*2)';
Memo1.Lines.Strings[4]:='(Если взят трейт Импульсивный: 2+ИН*2)';
Memo1.Lines.Strings[5]:='(Если взят трейт Умелец: 8+ИН*2)';
Memo1.Lines.Strings[6]:='Навыки Санитара(2), Доктора(1), Науки(3), Ремонта(2) и';
Memo1.Lines.Strings[7]:='Скитальца(2)';
end;

procedure TForm1.Label5Click(Sender: TObject); // Ловкость
begin
Memo1.Clear;
Memo1.ScrollBars:=ssAutoVertical;
Memo1.Lines.Strings[1]:='Ловкость';
Memo1.Lines.Strings[2]:='Влияет на:';
Memo1.Lines.Strings[3]:='Очки Жизни(2 за единицу)';
Memo1.Lines.Strings[4]:='Класс брони';
Memo1.Lines.Strings[5]:='Очки Действий(Целая часть(7+ЛВ/3))';
Memo1.Lines.Strings[6]:='Навыки Лёгкого(3), Тяжёлого(2), Энергетического(2),';
Memo1.Lines.Strings[7]:='Холодного(2), Метательного(4) оружия, Рукопашного боя(2),';
Memo1.Lines.Strings[8]:='Скрытности(3), Взлома(1), Воровства(3) и Ловушек(1)';
end;

procedure TForm1.Label7Click(Sender: TObject); // Удача
begin
Memo1.Clear;
Memo1.Lines.Strings[1]:='Удача';
Memo1.Lines.Strings[2]:='Влияет на:';
Memo1.Lines.Strings[3]:='Шанс крита';
Memo1.Lines.Strings[4]:='Все навыки(1)(Навык взлома(2))';
end;

// Кнопки характеристик
// Plus
procedure TForm1.Button1Click(Sender: TObject); // Сила
begin
if (ST > 0) and (ST < 10) and (P > 0) then begin
ST+=1; P-=1;
end;
LabelRefresh;
end;

procedure TForm1.Button2Click(Sender: TObject); // Восприятие
begin
if (PR > 0) and (PR < 10) and (P > 0) then begin
  PR+=1; P-=1;
end;
LabelRefresh;
end;

procedure TForm1.Button3Click(Sender: TObject); // Выносливость
begin
if (EN > 0) and (EN < 10) and (P > 0) then begin
  EN+=1; P-=1;
  end;
LabelRefresh;
end;

procedure TForm1.Button4Click(Sender: TObject); // Харизма
begin
if (CH > 0) and (CH < 10) and (P > 0) then begin
  CH+=1; P-=1;
  end;
LabelRefresh;
end;

procedure TForm1.Button5Click(Sender: TObject); // Интеллект
begin
if (IL > 0) and (IL < 10) and (P > 0) then begin
  IL+=1; P-=1;
  end;
LabelRefresh;
end;

procedure TForm1.Button6Click(Sender: TObject); // Ловкость
begin
if (DX > 0) and (DX < 10) and (P > 0) then begin
  DX+=1; P-=1;
  end;
LabelRefresh;
end;

procedure TForm1.Button7Click(Sender: TObject); // Удача
begin
if (LU > 0) and (LU < 10) and (P > 0) then begin
  LU+=1; P-=1;
  end;
LabelRefresh;
end;

// Minus
procedure TForm1.Button8Click(Sender: TObject); // Сила
label CruMat, Norm;
begin
if Cru then goto CruMat;
if (ST > 1) and (ST < 11) then begin
  ST-=1; P+=1; goto Norm;
  end;
CruMat:if (ST > 3) and (ST < 11) then begin
  ST-=1; P+=1;
  end;
Norm:LabelRefresh;
end;

procedure TForm1.Button14Click(Sender: TObject); // Восприятие
label StaMat, Norm;
begin
if Sta then goto StaMat;
if (PR > 1) and (PR < 11) then begin
  PR-=1; P+=1; goto Norm;
  end;
StaMat:if (PR > 2) and (PR < 11) then begin
  PR-=1; P+=1;
  end;
Norm:LabelRefresh;
end;

procedure TForm1.Button9Click(Sender: TObject); // Выносливость
label SkiMat, Norm;
begin
if Ski then goto SkiMat;
if (EN > 1) and (EN < 11) then begin
  EN-=1; P+=1; goto Norm;
  end;
SkiMat:if (EN > 3) and (EN < 11) then begin
  EN-=1; P+=1;
  end;
Norm:LabelRefresh;
end;

procedure TForm1.Button10Click(Sender: TObject); // Харизма
label SkiMat, Norm;
begin
if Ski then goto SkiMat;
if (CH > 1) and (CH < 11) then begin
  CH-=1; P+=1; goto Norm;
  end;
SkiMat:if (CH > 3) and (CH < 11) then begin
  CH-=1; P+=1;
  end;
Norm:LabelRefresh;
end;

procedure TForm1.Button11Click(Sender: TObject); // Интеллект
label SkiMat, Norm;
begin
if Ski then goto SkiMat;
if (IL > 1) and (IL < 11) then begin
  IL-=1; P+=1; goto Norm;
  end;
SkiMat:if (IL > 3) and (IL < 11) then begin
  IL-=1; P+=1;
  end;
Norm:LabelRefresh;
end;

procedure TForm1.Button12Click(Sender: TObject); // Ловкость
label SkBMat, SkiMat, Norm;
begin
if Ski then goto SkiMat;
if (SkB) or (Cam) then goto SkBMat;
if (DX > 1) and (DX < 11) then begin
  DX-=1; P+=1; goto Norm;
  end;
SkBMat:if (DX > 2) and (DX < 11) then begin
  DX-=1; P+=1;
  end;
SkiMat:if (DX > 3) and (DX < 11) then begin
  DX-=1; P+=1;
  end;
Norm:LabelRefresh;
end;

procedure TForm1.Button13Click(Sender: TObject); // Удача
begin
if (LU > 1) and (LU < 11) then begin
  LU-=1; P+=1;
  end;
LabelRefresh;
end;

//Трейты

function CountSelected(cg : TCheckGroup) : byte;
var i : byte;
begin
  Result := 0;;
  for i := 0 to cg.Items.Count - 1 do
    if cg.Checked[i] then Inc(Result);
end;

procedure TForm1.CheckGroup1ItemClick(Sender: TObject; Index: byte);
var
  i, c,j : byte;
  cg : TCheckGroup;
  s1, s2:string;
begin
  cg := Sender as TCheckGroup;
  c := CountSelected(cg);
  for i := 0 to cg.ControlCount - 1 do
    cg.Controls[i].Enabled := (c < 2) or cg.Checked[i];
case index of
0:if FaM then begin
  FaM := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  FaM:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='+(Харизма*3) к уровню лечения;';
  Memo1.Lines.Strings[1]:='+8 ОЖ к лечению Суперcтимуляторами;';
  Memo1.Lines.Strings[2]:='Действие яда на вас уменьшено в 2 раза;';
  Memo1.Lines.Strings[3]:='Любое изменение Очков Действий прибавит 1 Очко Жизни, но только 1 раз за действие';
  Memo1.Lines.Strings[4]:='Устойчивость к яду и радиации в 2 раза меньше;';
  Memo1.Lines.Strings[5]:='Устойчивость к яду и радиации от перков, наркотиков и предметов снижена в 2 раза';
  LabelRefresh; end;
1:if Cru then begin
  Cru := false;
  Memo1.Clear;
  ST-=2;
  LabelRefresh;
  end else begin
  Cru:= true;
  Memo1.Clear;
  Memo1.Lines.Strings[0]:='+2 Сила';
  Memo1.Lines.Strings[1]:='+25 к Рукопашным повреждениям';
  Memo1.Lines.Strings[2]:='- 1 Очко Действий';
  ST+=2;
  LabelRefresh; end;
2:if SkB then begin
  SkB := false;
  Memo1.Clear;
  DX-=1;
  LabelRefresh;
  end else begin
  SkB:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='+1 Ловкость';
  Memo1.Lines.Strings[1]:='+5 % к шансу уворота';
  Memo1.Lines.Strings[2]:='+10 Очков Жизни за каждый уворот';
  Memo1.Lines.Strings[3]:='Грузоподъёмность снижена(с +11 фут за единицу Силы до +7 фут за единицу Силы)';
  form2.BonusMemo.Lines.Add('+10 ОЗ за уворот;');
  DX+=1;
  LabelRefresh; end;
3:if OnH then begin
  OnH := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  OnH:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='Для одноручного оружия:';
  Memo1.Lines.Strings[1]:='  +60 к навыку стрельбы';
  Memo1.Lines.Strings[2]:='  +5 к урону';
  Memo1.Lines.Strings[3]:='  Игнорирование требования Силы';
  Memo1.Lines.Strings[4]:='Для двуручного оружия:';
  Memo1.Lines.Strings[5]:='  -40 к навыку стрельбы';
  LabelRefresh; end;
4:if Acc then begin
  Acc := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  Acc:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='+10% к шансу крита';
  Memo1.Lines.Strings[1]:='+1 Очко Действия к неприцельным выстрелам';
  LabelRefresh; end;
5:if Cam then begin
  Cam := false;
  Memo1.Clear;
  DX-=1;
  LabelRefresh;
  end else begin
  Cam:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='+1 Ловкость';
  Memo1.Lines.Strings[1]:='Эффект Подавление сбрасывается с первым тиком';
  Memo1.Lines.Strings[2]:='+2 ОД, если вы стреляете из небоевого режима';
  Memo1.Lines.Strings[3]:='+1 ОД в 10 секунд';
  Memo1.Lines.Strings[4]:='Ваш Класс брони равен 0';
  DX+=1;
  LabelRefresh; end;
6:if Thi then begin
  Thi := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  Thi:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssVertical;
  Memo1.Lines.Strings[0]:='Летающие и нелетающие ножи наносят на 10 больше урона';
  Memo1.Lines.Strings[1]:='Всё другое оружие имеет точность 5%';
  Memo1.Lines.Strings[2]:='Активны бонусы для вора*';
  Memo1.Lines.Strings[3]:='Вы не можете наносить критические удары';
  Memo1.Lines.Strings[4]:='Перк Бесшумный бег недоступен';
  Memo1.Lines.Strings[5]:='*Если на вас Боевая кожаная куртка, вы получаете +10% к Увороту и -30 к критроллу по вам, а если навык Воровства не на перезарядке, то при броске или ударе ножом вы кидаете противника в нокаут, при этом навык уходит на перезарядку на 30 секунд. Также вы можете находить тайники при использовании Воровства на контейнер(Шанс зависит от уровня навыка)';
  LabelRefresh; end;
7:if FaS then begin
  FaS := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  FaS:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='Прицельные атаки со всех видов оружия недоступны';
  Memo1.Lines.Strings[1]:='Неприцельные атаки со стрелкогого и метательного оружия стоят на 1 Очко Действия меньше';
  Memo1.Lines.Strings[3]:='Критический урон не увеличивается';
  Memo1.Lines.Strings[4]:='При использовании боевого навыка из него вычитается ваш уровень(не более 40)';
  LabelRefresh; end;
8:if Man then begin
  Man := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  Man:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='+125% к Атлетизму';
  Memo1.Lines.Strings[1]:='При убийстве игрока вы:';
  Memo1.Lines.Strings[2]:='  Выходите из боя';
  Memo1.Lines.Strings[3]:='  Получаете возможность бегать в бою на 3 секунды';
  Memo1.Lines.Strings[4]:='Жестокие анимации смерти для ваших противников';
  Memo1.Lines.Strings[5]:='Жестокие анимации смерти для вас';
  Memo1.Lines.Strings[6]:='Износ оружия и брони увеличен в 2 раза';
  LabelRefresh; end;
9:if EvE then begin
  EvE := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  EvE:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssVertical;
  Memo1.Lines.Strings[0]:='Повышен шанс критического промаха по вам*';
  Memo1.Lines.Strings[1]:='Повышен шанс критического промаха у вас*';
  Memo1.Lines.Strings[2]:='50% шанс, что наложенная на вас рана подействует на противника, а не на вас';
  Memo1.Lines.Strings[4]:='50% шанс, что ваш уворот превратится в промах противника';
  Memo1.Lines.Strings[5]:='5% шанс, что навык Санитара и Суперстимулятор подействуют на вас дважды за раз';
  Memo1.Lines.Strings[7]:='5% шанс, что Суперстимулятор не подействует на вас, a навык Санитара нанесёт 70 ед урона';
  LabelRefresh; end;
10:if GoS then begin
  GoS := false;
  Memo1.Clear;
  Dod:=GDod; HP:=GHP;
  LabelRefresh;
  end else begin
  GoS:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssVertical;
  Memo1.Lines.Strings[0]:='-15 ко всем боевым навыкам(Лёгкое, Тяжёлое, Энергетическое, Холодное, Метательное оружие и Рукопашный бой)';
  Memo1.Lines.Strings[2]:='+25 ко всем мирным навыкам(Санитар, Доктор, Красноречие, торговля)';
  Memo1.Lines.Strings[4]:='Перки берутся каждые 2 уровня';
  Memo1.Lines.Strings[5]:='Уберперки недоступны';
  Memo1.Lines.Strings[6]:='Уворот делится наполовину';
  Memo1.Lines.Strings[7]:='Люди становятся к вам добрее, а животные агрессивнее';
  LabelRefresh; end;
11:if Che then begin
  Che := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  Che:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='Длительность наркотиков увеличена в 3 раза';
  Memo1.Lines.Strings[1]:='Откаты наркотиков длятся 30 секунд';
  Memo1.Lines.Strings[3]:='Шанс получить зависимость увеличена в 2 раза';
  Memo1.Lines.Strings[4]:='Зависимость длится в 3 раза дольше';
  LabelRefresh; end;
12:if Sta then begin
  Sta := false;
  Memo1.Clear;
  PR-=1;
  LabelRefresh;
  end else begin
  Sta:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='Ваши попадания и промахи не могут быть критическими';
  Memo1.Lines.Strings[1]:='+25 к боевым навыкам при расчёте точности';
  Memo1.Lines.Strings[3]:='+1 Восприятие';
  PR+=1;
  LabelRefresh; end;
13:if FrB then begin
  FrB := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  FrB:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='+50 кг Грузоподъёмности';
  Memo1.Lines.Strings[1]:='-10 урона по вам';
  Memo1.Lines.Strings[3]:='Тики огня действуют на вас наполовину';
  Memo1.Lines.Strings[4]:='-20% Очков Жизни при лечении вас навыком Санитара';
  Memo1.Lines.Strings[5]:='-20 Очков Жизни при лечении вас СуперСтимулятором';
  LabelRefresh; end;
14:if Ski then begin
  Ski := false;
  Memo1.Clear;
  EN-=2; CH-=2; IL-=2; DX-=2; S-=1;
  LabelRefresh;
  end else begin
  Ski:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssVertical;
  Memo1.Lines.Strings[0]:='+25% к шансу Антикрита';
  Memo1.Lines.Strings[1]:='+15% к шансу Крита';
  Memo1.Lines.Strings[2]:='+2 к Выносливости, Харизме, Интеллекту и Ловкости';
  Memo1.Lines.Strings[3]:='Вы можете тагнуть 4 навыка';
  Memo1.Lines.Strings[4]:='+3 К Очкам Навыков за уровень';
  Memo1.Lines.Strings[5]:='Если вы атакуете первым, то можете выйти из боя через 5 секунд';
  Memo1.Lines.Strings[7]:='Перки берутся каждые 4 уровня';
  Memo1.lines.Strings[8]:='Вы не можете брать Уберперки и Бесшумный бег';
  EN+=2; CH+=2; IL+=2; DX+=2; S+=1;
  LabelRefresh; end;
15:if Imp then begin
  Imp := false;
  Memo1.Clear;
  LabelRefresh;
  end else begin
  Imp:= true;
  Memo1.Clear;
  Memo1.ScrollBars:=ssNone;
  Memo1.Lines.Strings[0]:='+1 к Очкам Действий';
  Memo1.Lines.Strings[1]:='30% шанс восстановить 1 Очко Действий при перезарядке';
  Memo1.Lines.Strings[2]:='+20% к навыку Метательного оружия';
  Memo1.Lines.Strings[3]:='Вы восстанавливаете Очки Действия во время движения на 25% быстрее';
  Memo1.Lines.Strings[5]:='-3 к Очкам Умений за уровень';
  LabelRefresh; end;
end; end;


//Навыки
function CountSelected2(cg : TCheckGroup) : byte;
var i : byte;
begin
  Result := 0;;
  for i := 0 to cg.Items.Count - 1 do
    if cg.Checked[i] then Inc(Result);
end;

procedure TForm1.CheckGroup2ItemClick(Sender: TObject; Index: byte);
var
  i, c : byte;
  cg : TCheckGroup;
begin
  cg := Sender as TCheckGroup;
  c := CountSelected2(cg);
  if Ski = false then
  for i := 0 to cg.ControlCount - 1 do
    cg.Controls[i].Enabled := (c < 3) or cg.Checked[i]
  else
  for i := 0 to cg.ControlCount - 1 do
    cg.Controls[i].Enabled := (c < 4) or cg.Checked[i];
case index of
0:if (SLiW) and (S>=0) then begin // Легкач
  s+=1;
  label30.Font.Color:=clDefault;
  form2.label30.Font.Color:=clDefault;
  form2.label76.Font.Color:=clDefault;
  SLiW:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label30.Font.Color:=clOlive;
  form2.label30.Font.Color:=clOlive;
  form2.label76.Font.Color:=clOlive;
  SLiW:=true;
  LabelRefresh; end;
1:if (SHeW) and (S>=0) then begin // Тяж
  s+=1;
  label31.Font.Color:=clDefault;
  form2.label31.Font.Color:=clDefault;
  form2.label77.Font.Color:=clDefault;
  SHeW:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label31.Font.Color:=clOlive;
  form2.label31.Font.Color:=clOlive;
  form2.label77.Font.Color:=clOlive;
  SHeW:=true;
  LabelRefresh; end;
2:if (SEnW) and (S>=0) then begin // Энергет
  s+=1;
  label32.Font.Color:=clDefault;
  form2.label32.Font.Color:=clDefault;
  form2.label78.Font.Color:=clDefault;
  SEnW:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label32.Font.Color:=clOlive;
  form2.label32.Font.Color:=clOlive;
  form2.label78.Font.Color:=clOlive;
  SEnW:=true;
  LabelRefresh; end;
3:if (SPun) and (S>=0) then begin // Рукопашка
  s+=1;
  label33.Font.Color:=clDefault;
  form2.label33.Font.Color:=clDefault;
  form2.label79.Font.Color:=clDefault;
  SPun:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label33.Font.Color:=clOlive;
  form2.label33.Font.Color:=clOlive;
  form2.label79.Font.Color:=clOlive;
  SPun:=true;
  LabelRefresh; end;
4:if (SCoW) and (S>=0) then begin // Холод
  s+=1;
  label34.Font.Color:=clDefault;
  form2.label34.Font.Color:=clDefault;
  form2.label80.Font.Color:=clDefault;
  SCoW:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label34.Font.Color:=clOlive;
  form2.label34.Font.Color:=clOlive;
  form2.label80.Font.Color:=clOlive;
  SCoW:=true;
  LabelRefresh; end;
5:if (SThW) and (S>=0) then begin // Метла
  s+=1;
  label35.Font.Color:=clDefault;
  form2.label35.Font.Color:=clDefault;
  form2.label81.Font.Color:=clDefault;
  SThW:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label35.Font.Color:=clOlive;
  form2.label35.Font.Color:=clOlive;
  form2.label81.Font.Color:=clOlive;
  SThW:=true;
  LabelRefresh; end;
6:if (SMed) and (S>=0) then begin // Санитарство
  s+=1;
  label36.Font.Color:=clDefault;
  form2.label36.Font.Color:=clDefault;
  form2.label82.Font.Color:=clDefault;
  SMed:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label36.Font.Color:=clOlive;
  form2.label36.Font.Color:=clOlive;
  form2.label82.Font.Color:=clOlive;
  SMed:=true;
  LabelRefresh; end;
7:if (SDoc) and (S>=0) then begin // Докторство
  s+=1;
  label37.Font.Color:=clDefault;
  form2.label37.Font.Color:=clDefault;
  form2.label83.Font.Color:=clDefault;
  SDoc:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label37.Font.Color:=clOlive;
  form2.label37.Font.Color:=clOlive;
  form2.label83.Font.Color:=clOlive;
  SDoc:=true;
  LabelRefresh; end;
8:if (SSne) and (S>=0) then begin // Скрытность
  s+=1;
  label38.Font.Color:=clDefault;
  form2.label38.Font.Color:=clDefault;
  form2.label84.Font.Color:=clDefault;
  SSne:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label38.Font.Color:=clOlive;
  form2.label38.Font.Color:=clOlive;
  form2.label84.Font.Color:=clOlive;
  SSne:=true;
  LabelRefresh; end;
9:if (SBre) and (S>=0) then begin // Взлом
  s+=1;
  label39.Font.Color:=clDefault;
  form2.label39.Font.Color:=clDefault;
  form2.label85.Font.Color:=clDefault;
  SBre:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label39.Font.Color:=clOlive;
  form2.label39.Font.Color:=clOlive;
  form2.label85.Font.Color:=clOlive;
  SBre:=true;
  LabelRefresh; end;
10:if (SThin) and (S>=0) then begin // Воровство
  s+=1;
  label40.Font.Color:=clDefault;
  form2.label40.Font.Color:=clDefault;
  form2.label86.Font.Color:=clDefault;
  SThin:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label40.Font.Color:=clOlive;
  form2.label40.Font.Color:=clOlive;
  form2.label86.Font.Color:=clOlive;
  SThin:=true;
  LabelRefresh; end;
11:if (STrap) and (S>=0) then begin // Ловушки
  s+=1;
  label41.Font.Color:=clDefault;
  form2.label41.Font.Color:=clDefault;
  form2.label87.Font.Color:=clDefault;
  STrap:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label41.Font.Color:=clOlive;
  form2.label41.Font.Color:=clOlive;
  form2.label87.Font.Color:=clOlive;
  STrap:=true;
  LabelRefresh; end;
12:if (SSci) and (S>=0) then begin // Наука
  s+=1;
  label42.Font.Color:=clDefault;
  form2.label42.Font.Color:=clDefault;
  form2.label88.Font.Color:=clDefault;
  SSci:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label42.Font.Color:=clOlive;
  form2.label42.Font.Color:=clOlive;
  form2.label88.Font.Color:=clOlive;
  SSci:=true;
  LabelRefresh; end;
13:if (SFix) and (S>=0) then begin // Ремонт
  s+=1;
  label43.Font.Color:=clDefault;
  form2.label43.Font.Color:=clDefault;
  form2.label89.Font.Color:=clDefault;
  SFix:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label43.Font.Color:=clOlive;
  form2.label43.Font.Color:=clOlive;
  form2.label89.Font.Color:=clOlive;
  SFix:=true;
  LabelRefresh; end;
14:if (SCha) and (S>=0) then begin // Красноречие
  s+=1;
  label44.Font.Color:=clDefault;
  form2.label44.Font.Color:=clDefault;
  form2.label90.Font.Color:=clDefault;
  SCha:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label44.Font.Color:=clOlive;
  form2.label44.Font.Color:=clOlive;
  form2.label90.Font.Color:=clOlive;
  SCha:=true;
  LabelRefresh; end;
15:if (STra) and (S>=0) then begin // Торговля
  s+=1;
  label45.Font.Color:=clDefault;
  form2.label45.Font.Color:=clDefault;
  form2.label91.Font.Color:=clDefault;
  STra:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label45.Font.Color:=clOlive;
  form2.label45.Font.Color:=clOlive;
  form2.label91.Font.Color:=clOlive;
  STra:=true;
  LabelRefresh; end;
16:if (SAtl) and (S>=0) then begin // Атлетизм
  s+=1;
  label46.Font.Color:=clDefault;
  form2.label46.Font.Color:=clDefault;
  form2.label92.Font.Color:=clDefault;
  SAtl:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label46.Font.Color:=clOlive;
  form2.label46.Font.Color:=clOlive;
  form2.label92.Font.Color:=clOlive;
  SAtl:=true;
  LabelRefresh; end;
17:if (SStr) and (S>=0) then begin // Скиталец
  s+=1;
  label47.Font.Color:=clDefault;
  form2.label47.Font.Color:=clDefault;
  form2.label75.Font.Color:=clDefault;
  SStr:=false;
  LabelRefresh;
  end else begin
  s-=1;
  label47.Font.Color:=clOlive;
  form2.label47.Font.Color:=clOlive;
  form2.label75.Font.Color:=clOlive;
  SStr:=true;
  LabelRefresh; end;
end; end;

//Кнопки

procedure TForm1.Button15Click(Sender: TObject); // Сброс
var i:byte;
begin
ST:=5; PR:=5; EN:=5; CH:=5; IL:=5; DX:=5; LU:=5; P:=5; S:=3;
label30.font.Color:=clDefault;
label31.font.Color:=clDefault;
label32.font.Color:=clDefault;
label33.font.Color:=clDefault;
label34.font.Color:=clDefault;
label35.font.Color:=clDefault;
label36.font.Color:=clDefault;
label37.font.Color:=clDefault;
label38.font.Color:=clDefault;
label39.font.Color:=clDefault;
label40.font.Color:=clDefault;
label41.font.Color:=clDefault;
label42.font.Color:=clDefault;
label43.font.Color:=clDefault;
label44.font.Color:=clDefault;
label45.font.Color:=clDefault;
label46.font.Color:=clDefault;
label47.font.Color:=clDefault;
form2.label30.font.Color:=clDefault;
form2.label31.font.Color:=clDefault;
form2.label32.font.Color:=clDefault;
form2.label33.font.Color:=clDefault;
form2.label34.font.Color:=clDefault;
form2.label35.font.Color:=clDefault;
form2.label36.font.Color:=clDefault;
form2.label37.font.Color:=clDefault;
form2.label38.font.Color:=clDefault;
form2.label39.font.Color:=clDefault;
form2.label40.font.Color:=clDefault;
form2.label41.font.Color:=clDefault;
form2.label42.font.Color:=clDefault;
form2.label43.font.Color:=clDefault;
form2.label44.font.Color:=clDefault;
form2.label45.font.Color:=clDefault;
form2.label46.font.Color:=clDefault;
form2.label47.font.Color:=clDefault;
form2.label75.font.Color:=clDefault;
form2.label76.font.Color:=clDefault;
form2.label77.font.Color:=clDefault;
form2.label78.font.Color:=clDefault;
form2.label79.font.Color:=clDefault;
form2.label80.font.Color:=clDefault;
form2.label81.font.Color:=clDefault;
form2.label82.font.Color:=clDefault;
form2.label83.font.Color:=clDefault;
form2.label84.font.Color:=clDefault;
form2.label85.font.Color:=clDefault;
form2.label86.font.Color:=clDefault;
form2.label87.font.Color:=clDefault;
form2.label88.font.Color:=clDefault;
form2.label89.font.Color:=clDefault;
form2.label90.font.Color:=clDefault;
form2.label91.font.Color:=clDefault;
form2.label92.font.Color:=clDefault;
for i := 1 to form1.CheckGroup1.ControlCount-1 do begin
  checkgroup1.Checked[i]:=false;
  CheckGroup1.Controls[i].Enabled:=true; end;
for i := 1 to form1.CheckGroup2.ControlCount-1 do begin
  form1.checkgroup2.Checked[i]:=false;
  form1.CheckGroup2.Controls[i].Enabled:=true; end;
SLiW:=false; SHeW:=false; SEnW:=false; SPun:=false; SCoW:=false; SThW:=false; SMed:=false; SDoc:=false; SSne:=false; SBre:=false; SThin:=false; STrap:=false; SSci:=false; SFix:=false; SCha:=false; STra:=false; SAtl:=false; SStr:=false;
FaM:=false; Cru:=false; SkB:=false; OnH:=false; Acc:=false; Cam:=false; Thi:=false; FaS:=false; Man:=false; EvE:=false; GoS:=false; Che:=false; Sta:=false; FrB:=false; Ski:=false; Imp:=false;
LabelRefresh;
end;

procedure TForm1.Button17Click(Sender: TObject); // Готово
label a;
begin
  if (ST>10) or (PR>10) or (EN>10) or (CH>10) or (IL>10) or (DX>10) or (LU>10) then begin
   showmessage('Перераспределите навыки!');
   goto a; end;
  if (P = 0) and (S = 0) then begin
   Form2.Show;
   Form1.Hide; end
  else if (P<>0) and (S<>0) then showmessage('Очки рапределения и спец. навыков не потрачены')
  else if S<>0 then showmessage('Не выбраны специальные навыки!')
  else showmessage('Очки распределения не потрачены!');
a:end;

procedure TForm1.Button18Click(Sender: TObject); // Сохранить в лог
var i:byte;
  const num='1234567890';
begin
Memo2.Lines.Add(Edit1.text);
Memo2.Lines.Add(Edit2.text);
Memo2.Lines.Add(Edit3.text);
Memo2.Lines.Add(Edit5.text);
Memo2.Lines.Add(Edit4.text);
Memo2.Lines.Add(Edit6.text);
Memo2.Lines.Add(Edit7.text);
Memo2.Lines.Add(Edit9.text);
for i := 0 to Checkgroup1.ControlCount - 1 do
if Checkgroup1.Checked[i] then Memo2.Lines.Add(inttostr(i));
for i := 1 to 10 do if memo2.Lines.Strings[8] <> num[i] then memo2.Lines.Strings[8]:=inttostr(-1) else break;
for i := 1 to 10 do if memo2.Lines.Strings[9] <> num[i] then memo2.Lines.Strings[9]:=inttostr(-1) else break;
if SaveDialog1.Execute then Memo2.Lines.Savetofile(SaveDialog1.FileName) else Exit;
end;

procedure TForm1.Button16Click(Sender: TObject); // Открыть из лога
var i : shortint;
begin
if OpenDialog1.Execute then Memo2.Lines.LoadFromFile(OpenDialog1.FileName) else Exit;
ST:=strtoint(memo2.Lines.Strings[0]);
PR:=strtoint(memo2.Lines.Strings[1]);
EN:=strtoint(memo2.Lines.Strings[2]);
CH:=strtoint(memo2.Lines.Strings[3]);
IL:=strtoint(memo2.Lines.Strings[4]);
DX:=strtoint(memo2.Lines.Strings[5]);
LU:=strtoint(memo2.Lines.Strings[6]);
P:=strtoint(memo2.Lines.Strings[7]);
for i := 0 to Checkgroup1.ControlCount - 1 do
if (memo2.Lines.Strings[8]<>'-1') and (i=strtoint(Memo2.Lines.Strings[8])) then Checkgroup1.checked[i]:=true;
if (memo2.Lines.Strings[9]<>'-1') and (i=strtoint(Memo2.Lines.Strings[9])) then Checkgroup1.checked[i]:=true;
LabelRefresh;
end;
end.
