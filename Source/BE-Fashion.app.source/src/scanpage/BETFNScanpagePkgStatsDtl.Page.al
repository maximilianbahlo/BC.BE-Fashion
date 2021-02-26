/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407515 "BET FN Scanpage Pkg Stats Dtl"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Scanpage Pack. Statistic Det.';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "BET FN Package Line";

    layout
    {
        area(content)
        {
            group(Control1117300001)
            {
                ShowCaption = false;
                field(InputWS_N; PackageHeader_GT."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the InputWS_N.';
                    Caption = 'Package No.';
                    Editable = false;
                    TableRelation = "BET FN Package Header";
                }
            }
            repeater(Control1119402001)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Colour; Rec.Colour + '  ' + Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Caption = 'Colour';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Caption = 'Quantity';
                    DecimalPlaces = 0 : 2;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Colour Description");
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempPackageLine_GTT.Copy(Rec);
        Found_L := TempPackageLine_GTT.Find(Which);
        Rec := TempPackageLine_GTT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        TempPackageLine_GTT.Copy(Rec);
        ResultSteps_L := TempPackageLine_GTT.Next(Steps);
        Rec := TempPackageLine_GTT;
        exit(ResultSteps_L);
    end;

    var
        PackageHeader_GT: Record "BET FN Package Header";
        TempPackageLine_GTT: Record "BET FN Package Line" temporary;

    [Scope('OnPrem')]
    procedure SetPackageHeader(PackageHeader_PT: Record "BET FN Package Header")
    begin
        PackageHeader_GT := PackageHeader_PT;
    end;

    [Scope('OnPrem')]
    procedure CreateLines(PackageHeader_PT: Record "BET FN Package Header")
    var
        PackageLine_LT: Record "BET FN Package Line";
    begin
        //Menge pro EAN addieren
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if PackageLine_LT.Find('-') then
            repeat
                TempPackageLine_GTT.Reset();
                TempPackageLine_GTT.SetRange("Document No.", PackageLine_LT."Document No.");
                TempPackageLine_GTT.SetRange("EAN-Code", PackageLine_LT."EAN-Code");
                if not TempPackageLine_GTT.FindFirst() then begin
                    TempPackageLine_GTT.Init();
                    TempPackageLine_GTT.TransferFields(PackageLine_LT);
                    TempPackageLine_GTT.Quantity := 0;
                    TempPackageLine_GTT.Insert();
                end;

                TempPackageLine_GTT.Quantity := TempPackageLine_GTT.Quantity + PackageLine_LT.Quantity;
                TempPackageLine_GTT.Modify();
            until PackageLine_LT.Next() = 0;
    end;
}

