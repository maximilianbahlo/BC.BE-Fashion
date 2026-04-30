namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

page 5594144 "NOS Size Key Matrix"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "NOS Size Key Matrix";
    SourceTableTemporary = true;
    Caption = 'NOS Size Key Matrix';
    Editable = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                FreezeColumn = Total;
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Size Run Group"; Rec."Size Run Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                    Editable = false;
                }
                field(Total; Total)
                {
                    Caption = 'Total %';
                    ToolTip = 'Specifies the total percentage.';
                    Editable = false;
                    BlankZero = true;
                    StyleExpr = TotalStyle;
                }
                field(Value01; ValueArray[1])
                {
                    CaptionClass = CaptionArray[1];
                    ToolTip = 'Specifies the percentage for size 1.';
                    Visible = Visible01;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size01, ValueArray[1]);
                    end;
                }
                field(Value02; ValueArray[2])
                {
                    CaptionClass = CaptionArray[2];
                    ToolTip = 'Specifies the percentage for size 2.';
                    Visible = Visible02;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size02, ValueArray[2]);
                    end;
                }
                field(Value03; ValueArray[3])
                {
                    CaptionClass = CaptionArray[3];
                    ToolTip = 'Specifies the percentage for size 3.';
                    Visible = Visible03;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size03, ValueArray[3]);
                    end;
                }
                field(Value04; ValueArray[4])
                {
                    CaptionClass = CaptionArray[4];
                    ToolTip = 'Specifies the percentage for size 4.';
                    Visible = Visible04;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size04, ValueArray[4]);
                    end;
                }
                field(Value05; ValueArray[5])
                {
                    CaptionClass = CaptionArray[5];
                    ToolTip = 'Specifies the percentage for size 5.';
                    Visible = Visible05;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size05, ValueArray[5]);
                    end;
                }
                field(Value06; ValueArray[6])
                {
                    CaptionClass = CaptionArray[6];
                    ToolTip = 'Specifies the percentage for size 6.';
                    Visible = Visible06;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size06, ValueArray[6]);
                    end;
                }
                field(Value07; ValueArray[7])
                {
                    CaptionClass = CaptionArray[7];
                    ToolTip = 'Specifies the percentage for size 7.';
                    Visible = Visible07;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size07, ValueArray[7]);
                    end;
                }
                field(Value08; ValueArray[8])
                {
                    CaptionClass = CaptionArray[8];
                    ToolTip = 'Specifies the percentage for size 8.';
                    Visible = Visible08;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size08, ValueArray[8]);
                    end;
                }
                field(Value09; ValueArray[9])
                {
                    CaptionClass = CaptionArray[9];
                    ToolTip = 'Specifies the percentage for size 9.';
                    Visible = Visible09;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size09, ValueArray[9]);
                    end;
                }
                field(Value10; ValueArray[10])
                {
                    CaptionClass = CaptionArray[10];
                    ToolTip = 'Specifies the percentage for size 10.';
                    Visible = Visible10;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size10, ValueArray[10]);
                    end;
                }
                field(Value11; ValueArray[11])
                {
                    CaptionClass = CaptionArray[11];
                    ToolTip = 'Specifies the percentage for size 11.';
                    Visible = Visible11;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size11, ValueArray[11]);
                    end;
                }
                field(Value12; ValueArray[12])
                {
                    CaptionClass = CaptionArray[12];
                    ToolTip = 'Specifies the percentage for size 12.';
                    Visible = Visible12;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size12, ValueArray[12]);
                    end;
                }
                field(Value13; ValueArray[13])
                {
                    CaptionClass = CaptionArray[13];
                    ToolTip = 'Specifies the percentage for size 13.';
                    Visible = Visible13;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size13, ValueArray[13]);
                    end;
                }
                field(Value14; ValueArray[14])
                {
                    CaptionClass = CaptionArray[14];
                    ToolTip = 'Specifies the percentage for size 14.';
                    Visible = Visible14;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size14, ValueArray[14]);
                    end;
                }
                field(Value15; ValueArray[15])
                {
                    CaptionClass = CaptionArray[15];
                    ToolTip = 'Specifies the percentage for size 15.';
                    Visible = Visible15;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size15, ValueArray[15]);
                    end;
                }
                field(Value16; ValueArray[16])
                {
                    CaptionClass = CaptionArray[16];
                    ToolTip = 'Specifies the percentage for size 16.';
                    Visible = Visible16;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size16, ValueArray[16]);
                    end;
                }
                field(Value17; ValueArray[17])
                {
                    CaptionClass = CaptionArray[17];
                    ToolTip = 'Specifies the percentage for size 17.';
                    Visible = Visible17;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size17, ValueArray[17]);
                    end;
                }
                field(Value18; ValueArray[18])
                {
                    CaptionClass = CaptionArray[18];
                    ToolTip = 'Specifies the percentage for size 18.';
                    Visible = Visible18;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size18, ValueArray[18]);
                    end;
                }
                field(Value19; ValueArray[19])
                {
                    CaptionClass = CaptionArray[19];
                    ToolTip = 'Specifies the percentage for size 19.';
                    Visible = Visible19;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size19, ValueArray[19]);
                    end;
                }
                field(Value20; ValueArray[20])
                {
                    CaptionClass = CaptionArray[20];
                    ToolTip = 'Specifies the percentage for size 20.';
                    Visible = Visible20;
                    Editable = IsEditable;
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        StoreDataToTable(Rec.Size20, ValueArray[20]);
                    end;
                }
            }
        }
    }

    var
        GlobalNOSKeyHeader: Record "NOS Size Key Header";
        Total: Decimal;
        ValueArray: array[20] of Decimal;
        CaptionArray: array[20] of Text;
        Visible01: Boolean;
        Visible02: Boolean;
        Visible03: Boolean;
        Visible04: Boolean;
        Visible05: Boolean;
        Visible06: Boolean;
        Visible07: Boolean;
        Visible08: Boolean;
        Visible09: Boolean;
        Visible10: Boolean;
        Visible11: Boolean;
        Visible12: Boolean;
        Visible13: Boolean;
        Visible14: Boolean;
        Visible15: Boolean;
        Visible16: Boolean;
        Visible17: Boolean;
        Visible18: Boolean;
        Visible19: Boolean;
        Visible20: Boolean;
        IsEditable: Boolean;
        TotalStyle: Text;

    trigger OnAfterGetRecord()
    begin
        LoadDataFromTable();

        TotalStyle := Format(PageStyle::None);
        if Rec."Size Run Code" = '' then
            if Total <> 100 then
                TotalStyle := Format(PageStyle::Unfavorable)
            else
                TotalStyle := Format(PageStyle::Favorable);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        IsEditable := (Rec."Size Run Code" <> '');
    end;

    procedure SetHeader(var NOSSizeKeyHeader: Record "NOS Size Key Header")
    begin
        GlobalNOSKeyHeader := NOSSizeKeyHeader;
    end;

    procedure SetTempTable(var TempNOSSizeKeyMatrix: Record "NOS Size Key Matrix" temporary)
    begin
        Rec.Reset();
        Rec.DeleteAll();
        TempNOSSizeKeyMatrix.Reset();
        if TempNOSSizeKeyMatrix.FindSet() then begin
            repeat
                Rec.Init();
                Rec.TransferFields(TempNOSSizeKeyMatrix, true);
                Rec.Insert();
            until TempNOSSizeKeyMatrix.Next() = 0;

            Rec.FindFirst();
            SetSizeDescriptions();
            SetColumnsVisible();
        end;
    end;

    local procedure SetSizeDescriptions()
    var
        RecRef: RecordRef;
        FldRef: FieldRef;
        TextVar: Text;
        i: Integer;
    begin
        for i := 1 to 20 do begin
            RecRef.GetTable(Rec);
            FldRef := RecRef.Field(i + 10);
            Evaluate(TextVar, Format(FldRef.Value()));
            CaptionArray[i] := '1,5,,' + TextVar;
        end;
    end;

    procedure SetColumnsVisible()
    var
        Empty: Text;
    begin
        Empty := '1,5,,';
        Visible01 := CaptionArray[1] <> Empty;
        Visible02 := CaptionArray[2] <> Empty;
        Visible03 := CaptionArray[3] <> Empty;
        Visible04 := CaptionArray[4] <> Empty;
        Visible05 := CaptionArray[5] <> Empty;
        Visible06 := CaptionArray[6] <> Empty;
        Visible07 := CaptionArray[7] <> Empty;
        Visible08 := CaptionArray[8] <> Empty;
        Visible09 := CaptionArray[9] <> Empty;
        Visible10 := CaptionArray[10] <> Empty;
        Visible11 := CaptionArray[11] <> Empty;
        Visible12 := CaptionArray[12] <> Empty;
        Visible13 := CaptionArray[13] <> Empty;
        Visible14 := CaptionArray[14] <> Empty;
        Visible15 := CaptionArray[15] <> Empty;
        Visible16 := CaptionArray[16] <> Empty;
        Visible17 := CaptionArray[17] <> Empty;
        Visible18 := CaptionArray[18] <> Empty;
        Visible19 := CaptionArray[19] <> Empty;
        Visible20 := CaptionArray[20] <> Empty;
    end;

    procedure ShowNewTable()
    var
        TempNOSKeyMatrix: Record "NOS Size Key Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        TempNOSKeyMatrix.Init();
        DispoPlanNOSMgt.FillTempTableSizeKey(GlobalNOSKeyHeader, TempNOSKeyMatrix);
        SetTempTable(TempNOSKeyMatrix);
        CurrPage.Update(false);
    end;

    procedure UpdateSubpage()
    begin
        Rec.FindFirst();
        SetSizeDescriptions();
        SetColumnsVisible();
        CurrPage.Update(false);
    end;

    local procedure StoreDataToTable(Size: Code[10]; Value: Decimal)
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        DispoPlanNOSMgt.StoreSizeKeyValuesToTable(Rec, Size, Value, GlobalNOSKeyHeader);
        ShowNewTable();
    end;

    local procedure LoadDataFromTable()
    begin
        Total := Rec.Total;
        ValueArray[1] := Rec.Value01;
        ValueArray[2] := Rec.Value02;
        ValueArray[3] := Rec.Value03;
        ValueArray[4] := Rec.Value04;
        ValueArray[5] := Rec.Value05;
        ValueArray[6] := Rec.Value06;
        ValueArray[7] := Rec.Value07;
        ValueArray[8] := Rec.Value08;
        ValueArray[9] := Rec.Value09;
        ValueArray[10] := Rec.Value10;
        ValueArray[11] := Rec.Value11;
        ValueArray[12] := Rec.Value12;
        ValueArray[13] := Rec.Value13;
        ValueArray[14] := Rec.Value14;
        ValueArray[15] := Rec.Value15;
        ValueArray[16] := Rec.Value16;
        ValueArray[17] := Rec.Value17;
        ValueArray[18] := Rec.Value18;
        ValueArray[19] := Rec.Value19;
        ValueArray[20] := Rec.Value20;
    end;
}
