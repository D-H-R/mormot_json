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
    Button3: TButton;
    Memo1: TMemo;
    procedure Button3Click(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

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

end.
