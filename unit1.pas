unit Unit1;

{$H+}

interface

{$I mormot.defines.inc}


uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls,
  mormot.core.base,       // Basic types and utilities
  mormot.core.Data,       // Advanced data structures (e.g., TDynArray, TSynDictionary)
  mormot.core.rtti,       // RTTI-based serialization (e.g., record/class to JSON)
  mormot.core.collections, // Generic collections like TSynQueue, TSynMap, TSynList;
  mormot.core.json,       // Core JSON read/write and parsing
  mormot.core.variants;   // Variant-based JSON values and dynamic typing


type

  TItem = record
    Name: string;
  end;

  TItemArray = array of TItem;

  TStorage = record
    Place: RawUtf8;
    Items: TArray<TItem>;
  end;

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Memo1: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.Button1Click(Sender: TObject);
var
  ItemDict: IKeyValue<RawUtf8, TItem>;
  Items: TDynArray;
  Data: TIntegerDynArray;
  Item: TItem;
  json: RawUtf8;
begin
  //ItemDict := Collections.NewKeyValue<RawUtf8, TItem>;
  //Items.Init(TypeInfo(Titem), nil);

  Item.Name := 'apple';
  Items.Add(Item);

  //ItemDict.Add('ID47', Item);
  //ItemDict['ID47'] := Item;

  //json := DynArraySaveJson(Items).;
  Memo1.Text := json;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  ItemArray: TItemArray;
  DA: TDynArray;
  Item: TItem;
  Json: RawUtf8;
begin
  // Initialize the TDynArray wrapper with RTTI and link to ItemArray
  DA.Init(TypeInfo(TItemArray), ItemArray);

  // Add first item
  Item.Name := 'apple';
  DA.Add(Item);

  // Add second item
  Item.Name := 'carrot';
  DA.Add(Item);

  Item.Name := 'carrot';
  DA.Add(Item);

  // Serialize to JSON
  Json := DynArraySaveJson(ItemArray, TypeInfo(TItem));

  // Output result
  Memo1.Text := Json;
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  Storage: TStorage;
  json: RawUtf8;
begin
  Storage.Place := 'Ocean';
  SetLength(Storage.Items, 2);
  Storage.Items[0].Name := 'Foo';
  Storage.Items[1].Name := 'Bar';

   Memo1.Text := RecordSaveJson(Storage, TypeInfo(TStorage));
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
end;

end.
