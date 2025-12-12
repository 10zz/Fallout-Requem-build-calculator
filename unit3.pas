unit Unit3;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, CheckLst,
  Grids, Buttons, Menus, Types;

type

  { TForm3 }

  TForm3 = class(TForm)
    BitBtn1: TBitBtn;
    Button1: TButton;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    PopupMenu1: TPopupMenu;
    StringGrid1: TStringGrid;
    procedure BitBtn1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure StringGrid1ButtonClick(Sender: TObject; aCol, aRow: Integer);
    procedure StringGrid1PrepareCanvas(sender: TObject; aCol, aRow: Integer;
      aState: TGridDrawState);
  private

  public

  end;

var PerksS:boolean;
  Perks:array[0..160] of boolean;
  PerksHis:array[1..99,0..160] of byte;
  SortA: boolean;
  Form3: TForm3;

implementation

{$R *.lfm}

uses unit1, unit2;

function PerkRefresh:boolean;
var i: byte;
begin
form3.StringGrid1.RowCount:=160; // Примерное количество ячеек перков
for i:=0 to form3.StringGrid1.RowCount-1 do
form3.StringGrid1.RowHeights[i]:=26;
for i:=0 to form3.StringGrid1.RowCount-1 do  // Очистка с каждым вызовом функции
form3.StringGrid1.Rows[i].Clear;
if (DX >=3) and (Perks[0]=false) and (LV>=2) and (LV<=29) then begin  // Перки с условиями
form3.StringGrid1.Cells[0,0]:='Бонус движения';
form3.stringgrid1.Cells[1,0]:='Каждые 10 секунд вы восстанавливаете 1 Очко Действия';
end;
if (PR>=7) and (Perks[1]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.Cells[0,1]:='Быстрая реакция';
form3.StringGrid1.Cells[1,1]:='+4 к Порядку действия';
end;
if (PR>=7) and (Perks[101]=false) and (LV>=2) and (LV<=29) and (Perks[1]) then begin
form3.StringGrid1.Cells[0,1]:='Быстрая реакция(2)';
form3.StringGrid1.Cells[1,1]:='+4 к Порядку действия';
end;
if (PR>=6) and (Perks[2]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.Cells[0,2]:='Больше крит. атак';
form3.StringGrid1.Cells[1,2]:='+10% к шансу критической атаки';
end;
if (ST>=6) and (EN>=6) and (Perks[3]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.RowHeights[3]:=60;
form3.StringGrid1.Cells[0,3]:='Переноска';
form3.StringGrid1.Cells[1,3]:='+50% к Атлетизму'#13#10'+100 кг Переносимого груза'#13#10'33% шанс избежать катание от дробовиков';
end;
if (Perks[4]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.Cells[0,4]:='Образование';
form3.StringGrid1.Cells[1,4]:='+50 Очков умений';
end;
if (Sci>=40) and (Fix>=40) and (Perks[5]=false) and (LV>=2) and (LV<=32) then begin
form3.StringGrid1.RowHeights[5]:=40;
form3.StringGrid1.Cells[0,5]:='Самоделкин';
form3.StringGrid1.Cells[1,5]:='+20% к Науке, +10% к Ремонту'#13#10'Вы можете видеть износ и количество поломок у предметов';
end;
if (Med>=40) and (Doc>=40) and (Perks[6]=false) and (LV>=2) and (LV<=32) then begin
form3.StringGrid1.Cells[0,6]:='Медик';
form3.StringGrid1.Cells[1,6]:='+10% к Санитару и Доктору';
end;
if (EN>=6) and (Str>=40) and (Perks[7]=false) and (LV>=2) and (LV<=32) then begin
form3.StringGrid1.Cells[0,7]:='Следопыт';
form3.StringGrid1.Cells[1,7]:='+25% к скорости передвижения по Глобальной карте';
end;
if (DX>=5) and (Perks[8]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.RowHeights[8]:=60;
form3.StringGrid1.Cells[0,8]:='Оптимизация';
form3.StringGrid1.Cells[1,8]:='-1 Очко Действия на перезарядку'#13#10'40% шанс восстановить 1 ОД при перезарядке'#13#10'25% шанс восстановить 1 ОД при использовании предмета';
end;
if (IL>=6) and (Perks[9]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.Cells[0,9]:='Самоучка';
form3.StringGrid1.Cells[1,9]:='+15% к получаемому опыту';
end;
if (IL>=6) and (Perks[102]=false) and (LV>=2) and (LV<=29) and (Perks[9]) then begin
form3.StringGrid1.Cells[0,9]:='Самоучка(2)';
form3.StringGrid1.Cells[1,9]:='+15% к получаемому опыту';
end;
if (IL>=6) and (Perks[103]=false) and (LV>=2) and (LV<=29) and (Perks[102]) then begin
form3.StringGrid1.Cells[0,9]:='Самоучка(3)';
form3.StringGrid1.Cells[1,9]:='+15% к получаемому опыту';
end;
if (PR>=5) and (Perks[10]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.RowHeights[10]:=40;
form3.StringGrid1.Cells[0,10]:='Осведомлённость';
form3.StringGrid1.Cells[1,10]:='Вы видите ОЗ, броню и предметы в руках персонажей'#13#10'При выстреле по противнику вы узнаете его шанс Антикрита и Уворота';
end;
if (CH>=5) and (Perks[11]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.Cells[0,11]:='Эгоист';
form3.StringGrid1.Cells[1,11]:='Вы выходите из боя при лечении Санитаром, если вы не облучены и не отравлены';
end;
if (DX>=7) and (Perks[12]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.Cells[0,12]:='Мастер ближнего боя';
form3.StringGrid1.Cells[1,12]:='При атаке рукопашным или холодным оружием к урону добавляется случайное'#13#10'значение вашей силы';
end;
if (PR>=6) and (Perks[13]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.RowHeights[13]:=40;
form3.StringGrid1.Cells[0,13]:='Бдительность';
form3.StringGrid1.Cells[1,13]:='+3 гексов Обзора'#13#10'Вы Восстанавливаете 1 ОД при промахе';
end;
if (IL<7) and (Perks[14]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.RowHeights[14]:=40;
form3.StringGrid1.Cells[0,14]:='Наблюдательность';
form3.StringGrid1.Cells[1,14]:='+1 к Интеллекту'#13#10'Вы получаете 200 опыта при прочтении книги';
end;
if (LV>=2) and (LV<=32) and (Perks[15]=false) then begin
form3.StringGrid1.Cells[0,15]:='Вор';
form3.StringGrid1.Cells[1,15]:='+10% к Скрытности, +25% к Взлому, Воровству и Ловушкам';
end;
if (DX>=5) and (LV>=2) and (LV<=32) and (Perks[16]=false) then begin
form3.StringGrid1.Cells[0,16]:='Обращение с оружием';
form3.StringGrid1.Cells[1,16]:='+3 Силы при расчёте силы для использования оружия'; end;
if (CH>=5) and (Perks[17]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.Cells[0,17]:='Быстрота';
form3.StringGrid1.Cells[1,17]:='+1 ОД'; end;
if (LU>=6) and (Perks[18]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.RowHeights[18]:=40;
form3.StringGrid1.Cells[0,18]:='Флаг удачи';
form3.StringGrid1.Cells[1,18]:='С вероятностью УД% книга и супер стимулятор подействуют дважды,'#13#10'а тик регенерации может дать 99 ОЖ, если вы не на глобальной карте';
end;
if (CH>=5) and (Perks[19]=false) and (LV>=2) and (LV<=29) then begin
form3.StringGrid1.RowHeights[19]:=40;
form3.StringGrid1.Cells[0,19]:='Стиляга';
form3.StringGrid1.Cells[1,19]:='Вы невосприимчивы к Контузии'#13#10'Скорость износа брони уменьшена в 4 раза';
end;
if (LV>=6) and (LV<=29) and (LU>=4) and (Perks[20]=false) then begin
form3.StringGrid1.Cells[0,20]:='Бонус точности';
form3.StringGrid1.Cells[1,20]:='+(Кол-во попавших пуль+10) к урону очереди';
end;
if (LV>=6) and (LV<=29) and (EN>=8) and (Perks[21]=false) then begin
form3.StringGrid1.RowHeights[21]:=60;
form3.StringGrid1.Cells[0,21]:='Быстрое лечение';
form3.StringGrid1.Cells[1,21]:='+(ХР*3) к Уроню лечения'#13#10'-0.2 секунды к задержке использования лекарств и наркотиков'#13#10'Вы восстанавливаете (Макс ОД/4) ОД при лечении Санитаром';
end;
if (LV>=6) and (LV<=29) and (ST>=7) and (Perks[22]=false) then begin
form3.StringGrid1.Cells[0,22]:='Крутизна';
form3.StringGrid1.Cells[1,22]:='+2 к трешхолдам и +5% к резистам Нормы и Огня';
end;
if (LV>=6) and (LV<=29) and (IL>=6) and (Perks[23]=false) then begin
form3.StringGrid1.RowHeights[23]:=80;
form3.StringGrid1.Cells[0,23]:='Меткость';
form3.StringGrid1.Cells[1,23]:='+2 к Восприятию, если Восприятие меньше или равно 3'#13#10'+2 к Восприятию при расчёте точности'#13#10'+6 к Радиусу обзора'#13#10'Уворот цели режется на 5%';
end;
if (LV>=6) and (LV<=29) and (CH>=6) and (Perks[24]=false) then begin
form3.StringGrid1.Cells[0,24]:='Двуличный';
form3.StringGrid1.Cells[1,24]:='+8 едениц Урона(кроме оружия с типом урона Огонь)';
end;
if (LV>=6) and (LV<=29) and (DX>=6) and (Perks[25]=false) then begin
form3.StringGrid1.Cells[0,25]:='Человек действия';
form3.StringGrid1.Cells[1,25]:='+1 Очко Действия';
end;
if (LV>=6) and (LV<=29) and (LU>=3) and (Perks[26]=false) then begin
form3.StringGrid1.RowHeights[26]:=80;
form3.StringGrid1.Cells[0,26]:='Счастливчик';
form3.StringGrid1.Cells[1,26]:='+УД к роллу крита(Ролл крита = УД от SPECAL + Счастливчик, не более 10)'#13#10'(Ролл крита - проверка на второй критический эффект при крит. попадании)'#13#10'Шанс в (УД - УД атакующего)%, что одиночная атака по вам нанесёт 1 ед. Урона'#13#10'Шанс в УД%, что использование Доктор восстановит ваше ОЗ и ОД';
end;
if (LV>=6) and (LV<=29) and (IL>=6) and (LiW>=160) and (Perks[27]=false) then begin
form3.StringGrid1.RowHeights[27]:=40;
form3.StringGrid1.Cells[0,27]:='Фанат дробовиков';
form3.StringGrid1.Cells[1,27]:='+30% к Лёгкому оружию и +20% к Ремонту'#13#10'+12 к урону от дробовиков';
end;
if (LV>=6) and (LV<=29) and (Perks[28]=false) then begin
form3.StringGrid1.RowHeights[28]:=40;
form3.StringGrid1.Cells[0,28]:='Приведение';
form3.StringGrid1.Cells[1,28]:='+40% к Скрытности'#13#10'Каждые 10 секунд вы восстанавливаете 1 ОД, если вы в Скрытности';
end;
if (LV>=6) and (LV<=29) and (PR>=7) and (Perks[29]=false) then begin
form3.StringGrid1.RowHeights[29]:=40;
form3.StringGrid1.Cells[0,29]:='Отличник';
form3.StringGrid1.Cells[1,29]:='+5% к Резистам от урона типа Плазма, Лазер и Электричество'#13#10'Иммунитет к сжиганию ОД';
end;
if (LV>=6) and (LV<=29) and (Perks[30]=false) then begin
form3.StringGrid1.RowHeights[30]:=40;
form3.StringGrid1.Cells[0,30]:='Непоседа';
form3.StringGrid1.Cells[1,30]:='+СЛ*5 к ОЗ'#13#10'Увеличение шанса на поиск уникальной локации';
end;
if (LV>=6) and (LV<=29) and (Med>=60) and (Doc>=40) and (Perks[31]=false) then begin
form3.StringGrid1.RowHeights[31]:=60;
form3.StringGrid1.Cells[0,31]:='Полевой санитар';
form3.StringGrid1.Cells[1,31]:='-4 секунды кулдауна Санитара(Базовый - 40с)'#13#10'+((ИН+УД)*3) к лечению Санитаром'#13#10'УД*2% шанс полностью восстановить ОЗ использованием Санитара';
end;
if (LV>=6) and (LV<=29) and (Perks[32]=false) and not(Perks[87]) then begin
form3.StringGrid1.RowHeights[32]:=60;
form3.StringGrid1.Cells[0,32]:='Крутой парень';
form3.StringGrid1.Cells[1,32]:='Шанс (Порядок>Рандом(от 0 до Порядок противника+100))% сжечь 3 ОД противника при вашей атаке'#13#10'Игнорирование требования Силы на дальность атаки Метательного оружия'#13#10'Игнор бонусов противника на срез урона при атаке в небоевом режиме';
end;
if (LV>=6) and (LV<=29) and (Perks[33]=false) and (DX>=8) and (LiW>=180) and not(GoS) and not(Perks[87]) and not(Perks[89]) then begin
form3.StringGrid1.RowHeights[33]:=60;
form3.StringGrid1.Cells[0,33]:='Ковбой';
form3.StringGrid1.Cells[1,33]:='При атаке пистолетом типа Лёгкое оружие:'#13#10'Восстанавливаете 1 ОД при прицельной атаке'#13#10'+5% к шансу крит.атаки'#13#10'Ваша атака, вводящая в боевой режим выбивает патроны цели в ваш инвентарь';
end;
if (LV>=6) and (LV<=29)  and (Perks[34]=false) and (CH>=4) then begin
form3.StringGrid1.Cells[0,34]:='Голем';
form3.StringGrid1.Cells[1,34]:='На вас не срабатывают растяжки и мины';
end;
if (LV>=6) and (LV<=29) and (Perks[35]=false) and (Pun>=200) then begin
form3.StringGrid1.RowHeights[35]:=40;
form3.StringGrid1.Cells[0,35]:='Ярость';
form3.StringGrid1.Cells[1,35]:='Вы можете наносить Яростный удар(Кд 10 сек), валящий противника на пол, отнимающий у него 1 ОД и'#13#10'получающий +8 к урону';
end;
if (LV>=6) and (LV<=29) and (Perks[36]=false) and (Atl>=50) then begin
form3.StringGrid1.RowHeights[36]:=40;
form3.StringGrid1.Cells[0,36]:='Атлетизм';
form3.StringGrid1.Cells[1,36]:='+50% к Атлетизму'#13#10'-2 секунды к выходу из боевого режима(Выход из боя не может быть меньше 5 сек)';
end;
if (LV>=6) and (LV<=29) and (Perks[37]=false) and (ST<10) then begin
form3.StringGrid1.RowHeights[37]:=40;
form3.StringGrid1.Cells[0,37]:='Получить Силу';
form3.StringGrid1.Cells[1,37]:='+1 к Силе'#13#10'+20 к ОЗ';
end;
if (LV>=6) and (LV<=29) and (Perks[38]=false) and (PR<10) then begin
form3.StringGrid1.RowHeights[38]:=40;
form3.StringGrid1.Cells[0,38]:='Получить Восприятие';
form3.StringGrid1.Cells[1,38]:='+1 к Восприятию'#13#10'+20 к ОЗ';
end;
if (LV>=6) and (LV<=29) and (Perks[39]=false) and (EN<10) then begin
form3.StringGrid1.RowHeights[39]:=40;
form3.StringGrid1.Cells[0,39]:='Получить Выносливость';
form3.StringGrid1.Cells[1,39]:='+1 к Выносливости'#13#10'+20 к ОЗ';
end;
if (LV>=6) and (LV<=29) and (Perks[40]=false) and (CH<10) then begin
form3.StringGrid1.RowHeights[40]:=40;
form3.StringGrid1.Cells[0,40]:='Получить Харизму';
form3.StringGrid1.Cells[1,40]:='+1 к Харизме'#13#10'+20 к ОЗ';
end;
if (LV>=6) and (LV<=29) and (Perks[41]=false) and (IL<10) then begin
form3.StringGrid1.RowHeights[41]:=40;
form3.StringGrid1.Cells[0,41]:='Получить Интеллект';
form3.StringGrid1.Cells[1,41]:='+1 к Интеллекту'#13#10'+20 к ОЗ';
end;
if (LV>=6) and (LV<=29) and (Perks[42]=false) and (DX<10) then begin
form3.StringGrid1.RowHeights[42]:=40;
form3.StringGrid1.Cells[0,42]:='Получить Ловкость';
form3.StringGrid1.Cells[1,42]:='+1 к Ловкости'#13#10'+20 к ОЗ';
end;
if (LV>=6) and (LV<=29) and (Perks[43]=false) and (LU<10) then begin
form3.StringGrid1.RowHeights[43]:=40;
form3.StringGrid1.Cells[0,43]:='Получить Удачу';
form3.StringGrid1.Cells[1,43]:='+1 к Удаче'#13#10'+20 к ОЗ';
end;
if (LV>=6) and (LV<=29) and (Perks[44]=false) and (CH>=2) then begin
form3.StringGrid1.Cells[0,44]:='Верткость';
form3.StringGrid1.Cells[1,44]:='+(Текущие ОД/2)% к Урвороту(Если не взят трейт Добродушный)';
end;
if (LV>=6) and (LV<=29) and (Perks[45]=false) and (DX>=5) then begin
form3.StringGrid1.RowHeights[45]:=100;
form3.StringGrid1.Cells[0,45]:='Лёгкие шаги';
form3.StringGrid1.Cells[1,45]:='+5 к Трешхолду Огня'#13#10'+15% к Резисту Взрыва'#13#10'-50% к урону Ловушек по вам'#13#10'50% шанс избежать активации Ловушки'#13#10'50% шанс изюежать крит. эффект Нокдаун';
end;
if (LV>=6) and (LV<=29) and (Perks[46]=false) and (ST>=6) then begin
form3.StringGrid1.RowHeights[46]:=100;
form3.StringGrid1.Cells[0,46]:='Человек-глыба';
form3.StringGrid1.Cells[1,46]:='Атака по вам, вводящая в боевой режим, наносит в 2 раза меньше урона'#13#10'(кроме погексовых)'#13#10'Оружие не выпадает из рук при крит. промахе или крит. атаке по вам'#13#10'Иммунитет к Подавлению от перка Огневая поддержка'#13#10'50% шанс избежать падение(Кроме Беретта-2050 "Оса")';
end;
if (LV>=6) and (LV<=29) and (Perks[47]=false) and (Doc>=80) then begin
form3.StringGrid1.RowHeights[47]:=60;
form3.StringGrid1.Cells[0,47]:='Опытный медик';
form3.StringGrid1.Cells[1,47]:='При лечении Санитаром минимум лечения берётся как среднее знач. первоначального'#13#10'максимума и минимума лечения'#13#10'При расчёте получения Раны +5 к Удаче';
end;
if (LV>=6) and (LV<=29) and (Perks[48]=false) and (PR>=5) then begin
form3.StringGrid1.Cells[0,48]:='Зоркий';
form3.StringGrid1.Cells[1,48]:='Игнорирование штрафа дыма на атаки очередью';
end;
if (LV>=6) and (LV<=29) and (Perks[49]=false) and (IL>=7) and (DX>=6) and ((Pun>=200) or (CoW>=200)) and not(Thi) then begin
form3.StringGrid1.RowHeights[49]:=40;
form3.StringGrid1.Cells[0,49]:='Цепной пёс';
form3.StringGrid1.Cells[1,49]:='Если расстояние до противника меньше 16 гексов, вы получаете (15-дистанция)% к Увороту'#13#10'от его дистанционных атак(Не более капа Уворота)';
end;
if (LV>=6) and (LV<=29) and (Perks[50]=false) then begin
form3.StringGrid1.Cells[0,50]:='Прицел';
form3.StringGrid1.Cells[1,50]:='+((60 - дистанция)/2)% к навыку при расчёте штрафа дыма';
end;
if (LV>=6) and (LV<=29) and (Perks[51]=false) and (Med>=40) then begin
form3.StringGrid1.RowHeights[51]:=80;
form3.StringGrid1.Cells[0,51]:='Лечение';
form3.StringGrid1.Cells[1,51]:='+40 к лечению Санитаром'#13#10'+20 к лечению Санитаром при ношении в доп. слоте сумки парамедика'#13#10'+20 к лечению Санитаром  другого персонажа и лечению от другого персонажа'#13#10'+5 к лечению Суперстимулятором';
end;
if (LV>=9) and (LV<=29) and (Perks[52]=false) and (DX>=4) then begin
form3.StringGrid1.Cells[0,52]:='Лучшие крит. атаки';
form3.StringGrid1.Cells[1,52]:='+20 к крит. роллу';
end;
if (LV>=9) and (LV<=29) and (Perks[53]=false) and (LU>=3) then begin
form3.StringGrid1.Cells[0,53]:='Увёртливость';
form3.StringGrid1.Cells[1,53]:='+10% к Увороту';
end;
if (LV>=9) and (LV<=29) and (Perks[54]=false) and (Bre>=150) then begin
form3.StringGrid1.RowHeights[54]:=80;
form3.StringGrid1.Cells[0,54]:='Вор-профессионал';
form3.StringGrid1.Cells[1,54]:='+40% к Взлому замков и Воровству'#13#10'отмычки не ломаются при взломе и не требуют ЛВ и ИН для снижения сложности взлома'#13#10'Возможность отыкрывать контейнеры монтировкой при Взломе 200% и больше'#13#10'Время восстановления ОЗ от Уровня лечения в Скрытности равно 10 секундам';
end;
if (LV>=9) and (LV<=29) and (Perks[55]=false) and (ST>=7) then begin
form3.StringGrid1.Cells[0,55]:='Ящерица';
form3.StringGrid1.Cells[1,55]:='50% шанс восстановить Сила*2 ОЗ, если вы получили урон в 65 ед. и больше';
end;
if (LV>=9) and (LV<=29) and (Perks[56]=false) then begin
form3.StringGrid1.Cells[0,56]:='Глаза и уши';
form3.StringGrid1.Cells[1,56]:='+2 к Восприятию';
end;
if (LV>=9) and (LV<=29) and (Perks[57]=false) and (IL>=4) then begin
form3.StringGrid1.RowHeights[57]:=60;
form3.StringGrid1.Cells[0,57]:='Пироманьяк';
form3.StringGrid1.Cells[1,57]:='+20 ед. урона от оружия с типом урона Огонь'#13#10'+15 к тикам Огня*'#13#10'+50% к защите от тиков Огня';
end;
if (LV>=9) and (LV<=29) and (Perks[58]=false) and (DX>=5) then begin
form3.StringGrid1.RowHeights[58]:=40;
form3.StringGrid1.Cells[0,58]:='Прыгучесть';
form3.StringGrid1.Cells[1,58]:='+1 ОД'#13#10'Быстрое восстановление из эффектов Нокаут и Нокдаун';
end;
if (LV>=9) and (LV<=29) and (Perks[59]=false) and (Sci>=180) then begin
form3.StringGrid1.RowHeights[59]:=100;
form3.StringGrid1.Cells[0,59]:='Токсиколог';
form3.StringGrid1.Cells[1,59]:='Иммунитет к отравлению через выстрелы и удары'#13#10'+(10-(ВС цели/2)) к урону по НПС'#13#10'При атаке одиночным выстрелом оружием типа Норма вы отравляете цель на 20 ур отравления'#13#10'(Если устойчивость к яду цели больше 75%, то расчет будет как при 75%)'#13#10'При броске газовой гранаты в гексе попадания образуется токсичная лужа';
end;
if (LV>=9) and (LV<=29) and (Perks[60]=false) and (PR>=7) and (DX>=7) and (ThW>=100) then begin
form3.StringGrid1.RowHeights[60]:=180;
form3.StringGrid1.Cells[0,60]:='Огневая поддержка';
form3.StringGrid1.Cells[1,60]:='+20% к Метательному оружию'#13#10'+1 к гексам действия дымовой и горчичной гранаты'#13#10'Дым и горчичный газ распространяется за 2 секунды'#13#10'Вы подавляете цель при:'#13#10'Одиночной атакой дробью(кроме Панкора Джекхаммера) с дистанции 3-15 гексов'#13#10'Одиночной атаке Лёгким оружием с перком Дальнобойное с дистанции более 23 гекс.'#13#10'Атаке очередью дробью и Тяжёлым оружием при дистанции 3 и более гексов'#13#10'50% шанс подавить цель на 1% Одиночной атакой'#13#10'-10% к точности по вам если вы в укрытии';
end;
if (LV>=9) and (LV<=29) and (Perks[61]=false) and (LU>=3) and not(Perks[89]) and not(Perks[98]) and not(Perks[33]) and not(Perks[87]) then begin
form3.StringGrid1.RowHeights[61]:=40;
form3.StringGrid1.Cells[0,61]:='Прищур';
form3.StringGrid1.Cells[1,61]:='+10% к крит. шансу'#13#10'+1 ОД при прицельном выстреле';
end;
if (LV>=9) and (LV<=29) and (Perks[62]=false) and (Thi) and (DX>=7) and (LU>=3) then begin
form3.StringGrid1.RowHeights[62]:=60;
form3.StringGrid1.Cells[0,62]:='Хитрость';
form3.StringGrid1.Cells[1,62]:='+30 к ОЗ'#13#10'+5% к увороту'#13#10'+50% к Атлетизму';
end;
if (LV>=9) and (LV<=29) and (Perks[63]=false) and (Trap>=200) then begin
form3.StringGrid1.RowHeights[63]:=60;
form3.StringGrid1.Cells[0,63]:='Мастер';
form3.StringGrid1.Cells[1,63]:='Боеприпасы игнорируют 5% резиста противника'#13#10'Вероятность УД%, что выстрел вызовет у противника эффект Боль'#13#10'(Эффекты работают на погексовые атаки)';
end;
if (LV>=9) and (LV<=29) and (Perks[64]=false) and (Med>=120) and (Doc>=100) then begin
form3.StringGrid1.RowHeights[64]:=60;
form3.StringGrid1.Cells[0,64]:='Полевой медик';
form3.StringGrid1.Cells[1,64]:='+20% к Санитару, +30% к Доктору'#13#10'+3 Удачи при лечении Санитаром'#13#10'-2 сек к вашему восстановлению Санитара и при лечении вас Санитаром'#13#10'Нет штрафов за лечение другого игрока';
end;
if (LV>=9) and (LV<=29) and (Perks[65]=false) and (ST>=8) and (ThW>=180) then begin
form3.StringGrid1.RowHeights[65]:=40;
form3.StringGrid1.Cells[0,65]:='Партизанская граната';
form3.StringGrid1.Cells[1,65]:='+10 к урону от всех гранат и ручного гранатомёта'#13#10'С шансом (ОД на бросок гранаты*10)% вам вернётся 1 ОД(включая РГ)';
end;
if (LV>=12) and (LV<=29) and (Perks[66]=false) and (Perks[53]) then begin
form3.StringGrid1.RowHeights[66]:=60;
form3.StringGrid1.Cells[0,66]:='Воодушевление';
form3.StringGrid1.Cells[1,66]:='+ЛВ*2% к Увороту(ЛВ от наркотиков идёт расчёт)'#13#10'При увороте вы восстанавливаете 1 ОД'#13#10'Антикрит равен 100% если ОЗ меньше (Макс ОЗ)/3';
end;
if (LV>=12) and (LV<=29) and (Perks[67]=false) and (PR>=6) and (LU>=2) then begin
form3.StringGrid1.RowHeights[67]:=60;
form3.StringGrid1.Cells[0,67]:='Удачный промах';
form3.StringGrid1.Cells[1,67]:='+1 ОД'#13#10'УД% шанс восстановить (Точность атакующего/10)ОД при промахе по вам'#13#10'Если шанс не сработал, восстанавливаете 1 ОД';
end;
if (LV>=12) and (LV<=29) and (Perks[68]=false) and (LU>=2) then begin
form3.StringGrid1.RowHeights[68]:=80;
form3.StringGrid1.Cells[0,68]:='Ветеран';
form3.StringGrid1.Cells[1,68]:='+30 ОЗ'#13#10'+10 КБ при расчётах по вам'#13#10'Игнорирование штрафа на прицельные атаки'#13#10'При атаке вы добавляете УД*6 сек Усталости у цели';
end;
if (LV>=12) and (LV<=29) and (Perks[69]=false) and (ST>=3) and (EN>=5) then begin
form3.StringGrid1.RowHeights[69]:=40;
form3.StringGrid1.Cells[0,69]:='Мутация';
form3.StringGrid1.Cells[1,69]:='+20 ОЗ'#13#10'+100 Очков умений';
end;
if (LV>=12) and (LV<=29) and (Perks[70]=false) and (CH>=5) and (IL>=6) then begin
form3.StringGrid1.RowHeights[70]:=60;
form3.StringGrid1.Cells[0,70]:='Регенерация';
form3.StringGrid1.Cells[1,70]:='+25 Уровней лечения'#13#10'Восстановление ОЗ равно Уровню лечения(Без перка равно половене от УЛ)'#13#10'Каждые 10 секунд вне боя лечите конечности(в зависимости от навыка Доктора)';
end;
if (LV>=12) and (LV<=29) and (Perks[71]=false) then begin
form3.StringGrid1.RowHeights[71]:=60;
form3.StringGrid1.Cells[0,71]:='Крепкий орешек';
form3.StringGrid1.Cells[1,71]:='-(СЛ+(ВС*3)) крит. ролла по вам'#13#10'Крит. урон по вам уменьшается на (1.5*УД+1.25*СЛ+ИН)%'#13#10'Уменьшение Урона от Пропуска хода и Нокаута по вам';
end;
if (LV>=12) and (LV<=29) and (Perks[72]=false) and (PR>=5) and (EN>=8) and not(FaS) and not(Perks[89]) then begin
form3.StringGrid1.Cells[0,72]:='Рефлексы';
form3.StringGrid1.Cells[1,72]:='-1 ОД к стоимости неприцельных атак всего оружия, кроме Инженерного и гранат';
end;
if (LV>=12) and (LV<=29) and (Perks[73]=false) and (Che) and not(Perks[90]) then begin
form3.StringGrid1.RowHeights[73]:=40;
form3.StringGrid1.Cells[0,73]:='Броня';
form3.StringGrid1.Cells[1,73]:='+60 к ОЗ'#13#10'-5 ко всем тикам';
end;
if (LV>=12) and (LV<=29) and (Perks[74]=false) and (EN>=7) and (Med>=200) then begin
form3.StringGrid1.RowHeights[74]:=60;
form3.StringGrid1.Cells[0,74]:='Кровопийца';
form3.StringGrid1.Cells[1,74]:='+20 к ОЗ'#13#10'Вы восстанавливаете ВС*2 ОЗ при атаке'#13#10'Вы снимаете эффект Нагрев при лечении Санитаром';
end;
if (LV>=12) and (LV<=29) and (Perks[75]=false) and (ST>=8) then begin
form3.StringGrid1.RowHeights[75]:=40;
form3.StringGrid1.Cells[0,75]:='Спортсмен';
form3.StringGrid1.Cells[1,75]:='+40 к ОЗ'#13#10'+10 к КБ';
end;
if (LV>=12) and (LV<=29) and (Perks[76]=false) and (LU>=5) and (Trap>=200) and (Sci>=150) then begin
form3.StringGrid1.RowHeights[76]:=60;
form3.StringGrid1.Cells[0,76]:='Взрывотехник';
form3.StringGrid1.Cells[1,76]:='Скрытность ваших Ловушек как при 300% навыка'#13#10'-0,4 сек кулдауна полевого переключателя'#13#10'Вы можете крафтить робота-шахида';
end;
if (LV>=12) and (LV<=29) and (Perks[77]=false) and (EN>=6) then begin
form3.StringGrid1.RowHeights[77]:=40;
form3.StringGrid1.Cells[0,77]:='Живчик';
form3.StringGrid1.Cells[1,77]:='+40 ОЗ'#13#10'+ХР*3 к Уровню лечения';
end;
if (LV>=12) and (LV<=29) and (Perks[78]=false) and (PR>=6) and (IL>=6) and (DX>=3) and (Fix>=180) then begin
form3.StringGrid1.RowHeights[78]:=80;
form3.StringGrid1.Cells[0,78]:='Боевой инженер';
form3.StringGrid1.Cells[1,78]:='+20 к Ремонту'#13#10'Инженерное оружие наносит полный урон(двухкратный)'#13#10'Вы можете ремонтировать оружие в руке и броню другого игрока при использовании Ремонт на нём'#13#10'*Дополняется*';
end;
if (LV>=12) and (LV<=29) and (Perks[79]=false) and (IL>=7) and (DX>=7) then begin
form3.StringGrid1.RowHeights[79]:=40;
form3.StringGrid1.Cells[0,79]:='Дополнительные атаки';
form3.StringGrid1.Cells[1,79]:='(25+(Стоимость ОД на атаку)*10)% шанс восстановить 1 ОД при атаке оружием*'#13#10'*Кроме гранат и ближнего боя';
end;
if (LV>=12) and (LV<=29) and (Perks[80]=false) and (ST>=6) and (IL>=8) then begin
form3.StringGrid1.Cells[0,80]:='Иммунитет';
form3.StringGrid1.Cells[1,80]:='-СЛ к урону по вам';
end;
if (LV>=12) and (LV<=29) and (Perks[81]=false) and (IL>=7) and (LU>=2) and (Sci>=200) then begin
form3.StringGrid1.RowHeights[81]:=60;
form3.StringGrid1.Cells[0,81]:='Математик';
form3.StringGrid1.Cells[1,81]:='+30% к навыку при расчёте точности'#13#10'+10% к навыку при расчётах штрафа дыма для вас и -10% при расчёте по вам'#13#10'+10% к точности протиив цели в укрытии для вас и -10% к точности по вам в укрытии';
end;
if (LV>=12) and (LV<=29) and (Perks[82]=false) and (ST>=10) and (CoW>=120) then begin
form3.StringGrid1.Cells[0,82]:='Пробивающий удар';
form3.StringGrid1.Cells[1,82]:='Атаки рукопашкой и холодным оружием получают 1/3 резиста цели к конечному урону';
end;
if (LV>=12) and (LV<=29) and (Perks[83]=false) and not(Perks[94]) then begin
form3.StringGrid1.Cells[0,83]:='Старый вояка';
form3.StringGrid1.Cells[1,83]:='+20% к шансу Антикрита';
end;
if (LV>=12) and (LV<=29) and (Perks[84]=false) and (PR>=7) and (Sci>=200) then begin
form3.StringGrid1.Cells[0,84]:='Боевой аналитик';
form3.StringGrid1.Cells[1,84]:='При стрельбе из базук радиус взрыва увеличивается на 2 гекса';
end;
if (LV>=15) and (LV<=29) and (Perks[85]=false) and (DX>=6) then begin
form3.StringGrid1.Cells[0,85]:='Доп. рукопашные атаки';
form3.StringGrid1.Cells[1,85]:='-1 ОД к стоимости атак Рукопашки и Холодного оружия';
end;
if (LV>=15) and (LV<=29) and (Perks[86]=false) and (PR>=6) and (IL>=6) and (DX>=7) then begin
form3.StringGrid1.Cells[0,86]:='Бонус скорости';
form3.StringGrid1.Cells[1,86]:='-1 ОД к стоимости неприцельной атаки для оружия(кроме Инженерного)';
end;
if (LV>=15) and (LV<=29) and (Perks[87]=false) and (PR=10) and not(Thi) and not(GoS) and not(Ski) and not(Perks[89]) and not(Perks[93]) and not(Perks[94]) and not(Perks[2]) and not(Perks[52]) and not(Perks[98]) and not(Perks[61]) and not(Perks[32]) and not(Perks[91]) and not(Perks[33]) and not(Perks[92]) then begin
form3.StringGrid1.Cells[0,87]:='Бесшумный бег';
form3.StringGrid1.Cells[1,87]:='Вы можете бегать в Скрытности';
end;
if (LV>=15) and (LV<=29) and (Perks[88]=false) and (ST>=7) and (DX>=6) and (Pun>=100) and not(GoS) and not(Perks[82]) then begin
form3.StringGrid1.RowHeights[88]:=40;
form3.StringGrid1.Cells[0,88]:='Дробила';
form3.StringGrid1.Cells[1,88]:='+10% к шансу Антикрита'#13#10'Все атаки Рукопашнкой и Холодным оружием - критические';
end;
if (LV>=15) and (LV<=29) and (Perks[89]=false) and not(GoS) and not(Ski) and not(Perks[33]) and not(Perks[72]) and not(Perks[87]) and not(Perks[93]) and not(Perks[94]) and not(Perks[61]) and not(Perks[98]) then begin
form3.StringGrid1.RowHeights[89]:=60;
form3.StringGrid1.Cells[0,89]:='Снайпер';
form3.StringGrid1.Cells[1,89]:='+40% к шанску крит.атаки'#13#10'-1 ОД к стоимости приц. атак для Лёгкого, Тяжёлого, Инженерного и Энергооружия'#13#10'Ваша атака, вводящая в боевой режим, имеет 100% шанс попадания при навыке более 100%';
end;
if (LV>=15) and (LV<=29) and (Perks[90]=false) and (EN>=4) and not(Perks[73]) then begin
form3.StringGrid1.Cells[0,90]:='Сила жизни';
form3.StringGrid1.Cells[1,90]:='+60 ОЗ';
end;
if (LV>=15) and (LV<=29) and (Perks[91]=false) and (LU>=3) and not(Perks[87]) then begin
form3.StringGrid1.Cells[0,91]:='Концентрация';
form3.StringGrid1.Cells[1,91]:='-1 ОД к стоимости прицельных атак для Лёгкого, Тяжёлого, Метательного и Энергооружия';
end;
if (LV>=15) and (LV<=29) and (Perks[92]=false) and not(Perks[87]) then begin
form3.StringGrid1.RowHeights[92]:=40;
form3.StringGrid1.Cells[0,92]:='Авторитет';
form3.StringGrid1.Cells[1,92]:='Комбо из урона Взрывом, а потом очередью с дистанции 1-3 гексов'#13#10'даст противнику эффект Ошарашен с вероятностью (11+УД-УД цели)*3%';
end;
if (LV>=15) and (LV<=29) and (Perks[93]=false) and not(GoS) and not(Ski) and not(Perks[87]) and not(Perks[89]) and not(Perks[94]) then begin
form3.StringGrid1.RowHeights[93]:=60;
form3.StringGrid1.Cells[0,93]:='Неудержимый';
form3.StringGrid1.Cells[1,93]:='+((ЛВ/2)-1) ОД'#13#10'Вы восстанавливаете ОД на 7% быстрее'#13#10'Вы можете атаковать с двуручного оружия если у вас сломана рука';
end;
if (LV>=15) and (LV<=29) and (Perks[94]=false) and not(GoS) and not(Ski) and not(Perks[89]) and not(Perks[87]) and not(Perks[93]) and not(Perks[83]) then begin
form3.StringGrid1.RowHeights[94]:=60;
form3.StringGrid1.Cells[0,94]:='Терминатор';
form3.StringGrid1.Cells[1,94]:='Ваш Антикрит рассчитывается по формуле (СЛ+ВН)*5'#13#10'Кулдаун санитар рассчитывается по формуле 7500/навык'#13#10'Шанс вылечить сломанную конечность = 100% вне зависимости от Доктора';
end;
if (LV>=15) and (LV<=29) and (Perks[95]=false) and (PR>=7) and (Doc>=80) then begin
form3.StringGrid1.RowHeights[95]:=40;
form3.StringGrid1.Cells[0,95]:='Анатомия жизни';
form3.StringGrid1.Cells[1,95]:='+20% к Доктору'#13#10'+10 к урону(кроме инопланетян и роботов)';
end;
if (LV>=15) and (LV<=29) and (Perks[96]=false) and (IL=10) and (Doc>=230) then begin
form3.StringGrid1.RowHeights[96]:=40;
form3.StringGrid1.Cells[0,96]:='Военврач';
form3.StringGrid1.Cells[1,96]:='Расчёт лечения Санитаром как при 10 удачи'#13#10'С шансом (ХР - ХР цели)% вешает эффект Вялость при атаке одиночным выстрелом или ударом';
end;
if (LV>=15) and (LV<=29) and (Perks[97]=false) and (PR>=7) and (IL>=7) and (Str>=100) then begin
form3.StringGrid1.RowHeights[97]:=140;
form3.StringGrid1.Cells[0,97]:='Офицер';
form3.StringGrid1.Cells[1,97]:='+30 ОЗ'#13#10'Иммунитет к Подавлению от перка Огневая поддержка'#13#10'(При уровне 27 и выше и навыке Лёгкое, Тяжёлое, Метательное или Энергооружие 150 и больше)'#13#10'Последня атакованная вами цель окрашивается розовым для вас и вашей группы'#13#10'Вы и персонажи из вашей группы вашей фракции получаете:'#13#10' В 2 раза меньше очков подавления'#13#10'+5% к точности(До 95%)'#13#10'-5% точности противника по вам';
end;
if (LV>=15) and (LV<=29) and (Perks[98]=false) and not(Perks[89]) and not(Perks[87]) then begin
form3.StringGrid1.RowHeights[98]:=40;
form3.StringGrid1.Cells[0,98]:='Критическое мышление';
form3.StringGrid1.Cells[1,98]:='Каждый выстрел увеличивает шанс крита на 10%(Не более 3х раз)'#13#10'После выпадения крита обнуляется';
end;
if (LV>=15) and (LV<=29) and (Perks[99]=false) and (Doc>=200) then begin
form3.StringGrid1.Cells[0,99]:='Реаниматор';
form3.StringGrid1.Cells[1,99]:='Вы восстанавливаете 5 ОЗ при любом изменении ОЗ';
end;
if (LV>=15) and (LV<=29) and (Perks[100]=false) and (ST>=8) and (EN>=8) then begin
form3.StringGrid1.RowHeights[100]:=40;
form3.StringGrid1.Cells[0,100]:='Кабан';
form3.StringGrid1.Cells[1,100]:='Если на дистанции менее 15 гесов по вам проходит более 1 выстрела в секунду,'#13#10'то урон срезается на 15%';
end;
if (LV>=9) and (LV<=32) and (Perks[104]=false) and (ST>=4) then begin
form3.StringGrid1.Cells[0,101]:='Репликант';
form3.StringGrid1.Cells[1,101]:='Репликация снимает все эффекты и становится бесплатной';
end;
if (LV>=12) and (LV<=32) and (Perks[105]=false) and (IL>=6) then begin
form3.StringGrid1.Cells[0,102]:='Бывалый';
form3.StringGrid1.Cells[1,102]:='+7% к навыкам Лёгкого, Тяжёлого и Энергетического оружия';
end;
if (LV>=32) and (LV<=99) and (Perks[106]=false) and (ST>=6) and (DX>=6) then begin
form3.StringGrid1.Cells[0,103]:='Доп. рукопаш. повр.';
form3.StringGrid1.Cells[1,103]:='+3 к Рукопашным повреждениям';
end;
if (LV>=32) and (LV<=99) and (Perks[107]=false) and (ST>=6) and (DX>=6) and (Perks[106]) then begin
form3.StringGrid1.Cells[0,103]:='Доп. рукопаш. повр.(2)';
form3.StringGrid1.Cells[1,103]:='+3 к Рукопашным повреждениям';
end;
if (LV>=32) and (LV<=99) and (Perks[108]=false) and (ST>=6) and (DX>=6) and (Perks[107]) then begin
form3.StringGrid1.Cells[0,103]:='Доп. рукопаш. повр.(3)';
form3.StringGrid1.Cells[1,103]:='+3 к Рукопашным повреждениям';
end;
if (LV>=32) and (LV<=99) and (Perks[109]=false) and (EN>=6) and (IL>=4) then begin
form3.StringGrid1.Cells[0,104]:='Устойчивость к радиации';
form3.StringGrid1.Cells[1,104]:='+10 к Устойчивости к радиации';
end;
if (LV>=32) and (LV<=99) and (Perks[110]=false) and (EN>=6) and (IL>=4) and (Perks[109]) then begin
form3.StringGrid1.Cells[0,104]:='Устойчивость к радиации(2)';
form3.StringGrid1.Cells[1,104]:='+10 к Устойчивости к радиации';
end;
if (LV>=32) and (LV<=99) and (Perks[111]=false) and (EN>=6) and (IL>=6) and (Str>=40) then begin
form3.StringGrid1.Cells[0,105]:='Исследователь';
form3.StringGrid1.Cells[1,105]:='+10% к Скитальцу';
end;
if (LV>=32) and (LV<=99) and (Perks[112]=false) and (EN>=6) and (IL>=6) and (Str>=40) and (Perks[111]) then begin
form3.StringGrid1.Cells[0,105]:='Исследователь(2)';
form3.StringGrid1.Cells[1,105]:='+10% к Скитальцу';
end;
if (LV>=32) and (LV<=99) and (Perks[113]=false) and (EN>=6) and (IL>=6) and (Str>=40) and (Perks[112]) then begin
form3.StringGrid1.Cells[0,105]:='Исследователь(3)';
form3.StringGrid1.Cells[1,105]:='+10% к Скитальцу';
end;
if (LV>=32) and (LV<=99) and (Perks[114]=false) and (Tra>=200) then begin
form3.StringGrid1.Cells[0,106]:='Торговля';
form3.StringGrid1.Cells[1,106]:='+25% к стоимости предметов у НПС-торговцев';
end;
if (LV>=32) and (LV<=99) and (Perks[115]=false) and (EN>=3) then begin
form3.StringGrid1.Cells[0,107]:='Змееглот';
form3.StringGrid1.Cells[1,107]:='+10 устойчивости к яду';
end;
if (LV>=32) and (LV<=99) and (Perks[116]=false) and (EN>=3) and (Perks[115]) then begin
form3.StringGrid1.Cells[0,107]:='Змееглот(2)';
form3.StringGrid1.Cells[1,107]:='+10 устойчивости к яду';
end;
if (LV>=32) and (LV<=99) and (Perks[117]=false) and (IL>=4) then begin
form3.StringGrid1.Cells[0,108]:='Болтливость';
form3.StringGrid1.Cells[1,108]:='+10% к Красноречию';
end;
if (LV>=32) and (LV<=99) and (Perks[118]=false) and (DX>=8) and (Thin>=80) then begin
form3.StringGrid1.RowHeights[109]:=40;
form3.StringGrid1.Cells[0,109]:='Карманник';
form3.StringGrid1.Cells[1,109]:='При Воровстве игнорируется направление взгляда обворовываемого(кроме прямого)'#13#10'Также игнорируется вес и объем предмета';
end;
if (LV>=32) and (LV<=99) and (Perks[119]=false) and (EN>=8) then begin
form3.StringGrid1.RowHeights[110]:=60;
form3.StringGrid1.Cells[0,110]:='Скаут';
form3.StringGrid1.Cells[1,110]:='+1 к радиусу открытия клеток на Глобальной карте'#13#10'Увеличение радиуса Трекинга'#13#10'Увеличение шанса на поиск уникальной локации';
end;
if (LV>=32) and (LV<=99) and (Perks[120]=false) and (PR>=6) then begin
form3.StringGrid1.RowHeights[111]:=40;
form3.StringGrid1.Cells[0,111]:='Рейнджер';
form3.StringGrid1.Cells[1,111]:='+15% к Скитальцу'#13#10'Увеличение шанса на поиск кникальной локации';
end;
if (LV>=32) and (LV<=99) and (Perks[121]=false) and not(Perks[122]) then begin
form3.StringGrid1.Cells[0,112]:='Зарядка';
form3.StringGrid1.Cells[1,112]:='+5 ОЗ';
end;
if (LV>=32) and (LV<=99) and (Perks[122]=false) and not(Perks[121]) then begin
form3.StringGrid1.Cells[0,113]:='Закалка';
form3.StringGrid1.Cells[1,113]:='+6 Уровней лечения';
end;
if (LV>=32) and (LV<=99) and (Perks[123]=false) and (DX>=4) and (Trap>=75) then begin
form3.StringGrid1.RowHeights[114]:=80;
form3.StringGrid1.Cells[0,114]:='Эксперт-подрывник';
form3.StringGrid1.Cells[1,114]:='+1 гекс действия для динамита, мин, пластик. взрывчатки, растяжек'#13#10'и сигнал. ловушек'#13#10'+25% к урону капканов'#13#10'+50% к урону для сигнал. ловушек с пластидом и растяжек';
end;
if (LV>=32) and (LV<=99) and (Perks[124]=false) and (Thin>=40) then begin
form3.StringGrid1.Cells[0,115]:='Безвредность';
form3.StringGrid1.Cells[1,115]:='+40% к Воровству(при Карме не менее 50)';
end;
if (LV>=32) and (LV<=99) and (Perks[125]=false) then begin
form3.StringGrid1.Cells[0,116]:='Специалист';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[126]=false) and (Perks[125]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(2)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[127]=false) and (Perks[126]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(3)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[128]=false) and (Perks[127]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(4)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[129]=false) and (Perks[128]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(5)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[130]=false) and (Perks[129]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(6)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[131]=false) and (Perks[130]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(7)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[132]=false) and (Perks[131]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(8)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[133]=false) and (Perks[132]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(9)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[134]=false) and (Perks[133]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(10)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[135]=false) and (Perks[134]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(11)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[136]=false) and (Perks[135]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(12)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[137]=false) and (Perks[136]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(13)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[138]=false) and (Perks[137]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(14)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[139]=false) and (Perks[138]) then begin
form3.StringGrid1.Cells[0,116]:='Специалист(15)';
form3.StringGrid1.Cells[1,116]:='+1 Очко Умений';
end;
if (LV>=32) and (LV<=99) and (Perks[140]=false) and (CH<>10) then begin
form3.StringGrid1.Cells[0,117]:='Привлекательность';
form3.StringGrid1.Cells[1,117]:='+2 к макс. размеру группы(Работает на Офицера)';
end;
if (LV>=32) and (LV<=99) and (Perks[141]=false) and (Tra>=200) then begin
form3.StringGrid1.Cells[0,118]:='Негоциант';
form3.StringGrid1.Cells[1,118]:='+20 к Красноречию, Торговле и Опыту торговли';
end;
if (LV>=32) and (LV<=99) and (Perks[142]=false) then begin
form3.StringGrid1.Cells[0,119]:='Запаковка';
form3.StringGrid1.Cells[1,119]:='+22 к Переносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[143]=false) and (Tra>=240) then begin
form3.StringGrid1.Cells[0,120]:='Продажа';
form3.StringGrid1.Cells[1,120]:='+40% к Торговле и опыту торговли';
end;
if (LV>=32) and (LV<=99) and (Perks[144]=false) then begin
form3.StringGrid1.Cells[0,121]:='Карман';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[145]=false) and (Perks[144]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(2)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[146]=false) and (Perks[145]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(3)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[147]=false) and (Perks[146]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(4)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[148]=false) and (Perks[147]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(5)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[149]=false) and (Perks[148]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(6)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[150]=false) and (Perks[149]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(7)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[151]=false) and (Perks[150]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(8)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[152]=false) and (Perks[151]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(9)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[153]=false) and (Perks[152]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(10)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[154]=false) and (Perks[153]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(11)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[155]=false) and (Perks[154]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(12)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[156]=false) and (Perks[155]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(13)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[157]=false) and (Perks[156]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(14)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[158]=false) and (Perks[157]) then begin
form3.StringGrid1.Cells[0,121]:='Карман(15)';
form3.StringGrid1.Cells[1,121]:='+1 к Перносимому грузу';
end;
if (LV>=32) and (LV<=99) and (Perks[159]=false) and (ST>=8) and (IL>=8) and (Sci>=160) and (Fix>=160) then begin
form3.StringGrid1.RowHeights[122]:=40;
form3.StringGrid1.Cells[0,122]:='Золотые руки';
form3.StringGrid1.Cells[1,122]:='Добавляет крафт: Тренога турели, Пульт, Робот-разведчик, Пульт управ. роботом'#13#10'+30 к расчёту характеристик треноги турели и робота-разведчика';
end;

for i:=form3.StringGrid1.RowCount-1 downto 0 do // Очистка пустых строк
if form3.stringgrid1.Cells[0,i]='' then form3.stringgrid1.DeleteRow(i);

if SortA then begin // Запоминание сортировки
  form3.stringgrid1.SortOrder:=soAscending;
  form3.StringGrid1.SortColRow(true,0); end
else if not(SortA) then begin
  form3.stringgrid1.SortOrder:=soDescending;
  form3.StringGrid1.SortColRow(true,0); end;
end;

{ TForm3 }

procedure TForm3.Button1Click(Sender: TObject);  // Кнопка "Отмена"
begin
  PeP:=false;
  form3.Hide;
  form2.Enabled:=true;
  form2.SetFocus;
end;

procedure TForm3.BitBtn1Click(Sender: TObject); // Кнопка сортировки
begin
Popupmenu1.PopUp;
end;

procedure TForm3.MenuItem1Click(Sender: TObject); // Алфавит(возрастание)
begin
SortA:=true;
stringgrid1.SortOrder:=soAscending;
StringGrid1.SortColRow(true,0);
end;

procedure TForm3.MenuItem2Click(Sender: TObject); // Алфавит(убывание)
begin
SortA:=false;
stringgrid1.SortOrder:=soDescending;
StringGrid1.SortColRow(true,0);
end;

procedure TForm3.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
PeP:=false;
form3.Hide;
form2.Enabled:=true;
form2.SetFocus;
end;

procedure TForm3.FormShow(Sender: TObject);
begin
  PerkRefresh;
end;

procedure TForm3.StringGrid1ButtonClick(Sender: TObject; aCol, aRow: Integer); // При нажатии на кнопку с перком
var selt: string;
begin
selt:=stringgrid1.Cells[acol,arow];
if selt='Бонус движения' then Perks[0]:=true;
if selt='Быстрая реакция' then Perks[1]:=true;
if selt='Больше крит. атак' then Perks[2]:=true;
if selt='Переноска' then Perks[3]:=true;
if selt='Образование' then Perks[4]:=true;
if selt='Самоделкин' then Perks[5]:=true;
if selt='Медик' then Perks[6]:=true;
if selt='Следопыт' then Perks[7]:=true;
if selt='Оптимизация' then Perks[8]:=true;
if selt='Самоучка' then Perks[9]:=true;
if selt='Осведомлённость' then Perks[10]:=true;
if selt='Эгоист' then Perks[11]:=true;
if selt='Мастер ближнего боя' then Perks[12]:=true;
if selt='Бдительность' then Perks[13]:=true;
if selt='Наблюдательность' then Perks[14]:=true;
if selt='Вор' then Perks[15]:=true;
if selt='Обращение с оружием' then Perks[16]:=true;
if selt='Быстрота' then Perks[17]:=true;
if selt='Флаг удачи' then Perks[18]:=true;
if selt='Стиляга' then Perks[19]:=true;
if selt='Бонус точности' then Perks[20]:=true;
if selt='Быстрое лечение' then Perks[21]:=true;
if selt='Крутизна' then Perks[22]:=true;
if selt='Меткость' then Perks[23]:=true;
if selt='Двуличный' then Perks[24]:=true;
if selt='Человек действия' then Perks[25]:=true;
if selt='Счастливчик' then Perks[26]:=true;
if selt='Фанат дробовиков' then Perks[27]:=true;
if selt='Приведение' then Perks[28]:=true;
if selt='Отличник' then Perks[29]:=true;
if selt='Непоседа' then Perks[30]:=true;
if selt='Полевой санитар' then Perks[31]:=true;
if selt='Крутой парень' then Perks[32]:=true;
if selt='Ковбой' then Perks[33]:=true;
if selt='Голем' then Perks[34]:=true;
if selt='Ярость' then Perks[35]:=true;
if selt='Атлет' then Perks[36]:=true;
if selt='Получить Силу' then Perks[37]:=true;
if selt='Получить Восприятие' then Perks[38]:=true;
if selt='Получить Выносливость' then Perks[39]:=true;
if selt='Получить Харизму' then Perks[40]:=true;
if selt='Получить Интеллект' then Perks[41]:=true;
if selt='Получить Ловкость' then Perks[42]:=true;
if selt='Получить Удачу' then Perks[43]:=true;
if selt='Верткость' then Perks[44]:=true;
if selt='Лёгкие шаги' then Perks[45]:=true;
if selt='Человек-глыба' then Perks[46]:=true;
if selt='Опытный медик' then Perks[47]:=true;
if selt='Зоркий' then Perks[48]:=true;
if selt='Цепной пёс' then Perks[49]:=true;
if selt='Прицел' then Perks[50]:=true;
if selt='Лечение' then Perks[51]:=true;
if selt='Лучшие крит.атаки' then Perks[52]:=true;
if selt='Увёртливость' then Perks[53]:=true;
if selt='Вор-профессионал' then Perks[54]:=true;
if selt='Ящерица' then Perks[55]:=true;
if selt='Глаза и уши' then Perks[56]:=true;
if selt='Пироманьяк' then Perks[57]:=true;
if selt='Прыгучесть' then Perks[58]:=true;
if selt='Токсиколог' then Perks[59]:=true;
if selt='Огневая поддержка' then Perks[60]:=true;
if selt='Прищур' then Perks[61]:=true;
if selt='Хитрость' then Perks[62]:=true;
if selt='Мастер' then Perks[63]:=true;
if selt='Полевой медик' then Perks[64]:=true;
if selt='Партизанская граната' then Perks[65]:=true;
if selt='Воодушевление' then Perks[66]:=true;
if selt='Удачный промах' then Perks[67]:=true;
if selt='Ветеран' then Perks[68]:=true;
if selt='Мутация' then Perks[69]:=true;
if selt='Регенерация' then Perks[70]:=true;
if selt='Крепкий орешек' then Perks[71]:=true;
if selt='Рефлексы' then Perks[72]:=true;
if selt='Броня' then Perks[73]:=true;
if selt='Кровопийца' then Perks[74]:=true;
if selt='Спортсмен' then Perks[75]:=true;
if selt='Взрывотехник' then Perks[76]:=true;
if selt='Живчик' then Perks[77]:=true;
if selt='Боевой инженер' then Perks[78]:=true;
if selt='Дополнительные атаки' then Perks[79]:=true;
if selt='Иммунитет' then Perks[80]:=true;
if selt='Математик' then Perks[81]:=true;
if selt='Пробивающий удар' then Perks[82]:=true;
if selt='Старый вояка' then Perks[83]:=true;
if selt='Боевой аналитик' then Perks[84]:=true;
if selt='Доп. рукопашные атаки' then Perks[85]:=true;
if selt='Бонус скорости' then Perks[86]:=true;
if selt='Бесшуный бег' then Perks[87]:=true;
if selt='Дробила' then Perks[88]:=true;
if selt='Снайпер' then Perks[89]:=true;
if selt='Сила жизни' then Perks[90]:=true;
if selt='Концентрация' then Perks[91]:=true;
if selt='Авторитет' then Perks[92]:=true;
if selt='Неудержимый' then Perks[93]:=true;
if selt='Терминатор' then Perks[94]:=true;
if selt='Анатомия жизни' then Perks[95]:=true;
if selt='Военврач' then Perks[96]:=true;
if selt='Офицер' then Perks[97]:=true;
if selt='Критическое мышление' then Perks[98]:=true;
if selt='Реаниматор' then Perks[99]:=true;
if selt='Кабан' then Perks[100]:=true;
if selt='Быстрая реакция(2)' then Perks[101]:=true;
if selt='Самоучка(2)' then Perks[102]:=true;
if selt='Самоучка(3)' then Perks[103]:=true;
if selt='Репликант' then Perks[104]:=true;
if selt='Бывалый' then Perks[105]:=true;
if selt='Доп. рукопаш. повр.' then Perks[106]:=true;
if selt='Доп. рукопаш. повр.(2)' then Perks[107]:=true;
if selt='Доп. рукопаш. повр.(3)' then Perks[108]:=true;
if selt='Устойчивость к радиации' then Perks[109]:=true;
if selt='Устойчивость к радиации(2)' then Perks[110]:=true;
if selt='Исследователь' then Perks[111]:=true;
if selt='Исследователь(2)' then Perks[112]:=true;
if selt='Исследователь(3)' then Perks[113]:=true;
if selt='Торговля' then Perks[114]:=true;
if selt='Змееглот' then Perks[115]:=true;
if selt='Змееглот(2)' then Perks[116]:=true;
if selt='Болтливость' then Perks[117]:=true;
if selt='Карманник' then Perks[118]:=true;
if selt='Скаут' then Perks[119]:=true;
if selt='Рейнджер' then Perks[120]:=true;
if selt='Зарядка' then Perks[121]:=true;
if selt='Закалка' then Perks[122]:=true;
if selt='Эксперт-подрывник' then Perks[123]:=true;
if selt='Безвредность' then Perks[124]:=true;
if selt='Специалист' then Perks[125]:=true;
if selt='Специалист(2)' then Perks[126]:=true;
if selt='Специалист(3)' then Perks[127]:=true;
if selt='Специалист(4)' then Perks[128]:=true;
if selt='Специалист(5)' then Perks[129]:=true;
if selt='Специалист(6)' then Perks[130]:=true;
if selt='Специалист(7)' then Perks[131]:=true;
if selt='Специалист(8)' then Perks[132]:=true;
if selt='Специалист(9)' then Perks[133]:=true;
if selt='Специалист(10)' then Perks[134]:=true;
if selt='Специалист(11)' then Perks[135]:=true;
if selt='Специалист(12)' then Perks[136]:=true;
if selt='Специалист(13)' then Perks[137]:=true;
if selt='Специалист(14)' then Perks[138]:=true;
if selt='Специалист(15)' then Perks[139]:=true;
if selt='Привлекательность' then Perks[140]:=true;
if selt='Негоциант' then Perks[141]:=true;
if selt='Запаковка' then Perks[142]:=true;
if selt='Продажа' then Perks[143]:=true;
if selt='Карман' then Perks[144]:=true;
if selt='Карман(2)' then Perks[145]:=true;
if selt='Карман(3)' then Perks[146]:=true;
if selt='Карман(4)' then Perks[147]:=true;
if selt='Карман(5)' then Perks[148]:=true;
if selt='Карман(6)' then Perks[149]:=true;
if selt='Карман(7)' then Perks[150]:=true;
if selt='Карман(8)' then Perks[151]:=true;
if selt='Карман(9)' then Perks[152]:=true;
if selt='Карман(10)' then Perks[153]:=true;
if selt='Карман(11)' then Perks[154]:=true;
if selt='Карман(12)' then Perks[155]:=true;
if selt='Карман(13)' then Perks[156]:=true;
if selt='Карман(14)' then Perks[157]:=true;
if selt='Карман(15)' then Perks[158]:=true;
if selt='Золотые руки' then Perks[159]:=true;
PeP:=false; // Переменная-наблюдатель за выбором перка
PerksS:=true; // Возможно, тоже переменная-наблюдатель, не помню
form2.PerkCapt; // Применение свойств перков
form2.Button19.Visible:=false; // Угасание кнопки вызова form3
form2.Button19.Enabled:=false;
form2.Enabled:=true;
form2.SetFocus;
Form3.Hide;
PerkRefresh;
end;

procedure TForm3.StringGrid1PrepareCanvas(sender: TObject; aCol, aRow: Integer; // Процедура переноса текста в таблице
  aState: TGridDrawState);
var
  MyTextStyle: TTextStyle;
begin
  MyTextStyle := StringGrid1.Canvas.TextStyle;
  MyTextStyle.SingleLine := false;
  StringGrid1.Canvas.TextStyle := MyTextStyle;
end;

end.

