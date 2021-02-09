/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407695 "BET FN MDE Package Stats Dtl"
{
    Caption = 'MDE Package Statistic Detail';
    DataCaptionFields = "Document No.";
    Editable = false;
    PageType = Document;
    SourceTable = "BET FN Package Line";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Control1117300001)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item no..';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item 2 no..';
                    Visible = false;
                }
                field(Colour; Colour + '  ' + "Colour Description" + '  ' + "Size Run" + ' ' + Size)
                {
                    ApplicationArea = All;
                    Caption = 'Colour';
                    ToolTip = 'Specifies the colour.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item variant.';
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Caption = 'Quantity';
                    DecimalPlaces = 0 : 2;
                    ToolTip = 'Specifies the quantity in Package.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        CalcFields("Colour Description");
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        PackageLine_GTT.Copy(Rec);
        Found_L := PackageLine_GTT.Find(Which);
        Rec := PackageLine_GTT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        PackageLine_GTT.Copy(Rec);
        ResultSteps_L := PackageLine_GTT.Next(Steps);
        Rec := PackageLine_GTT;
        exit(ResultSteps_L);
    end;

    var
        PackageHeader_GT: Record "BET FN Package Header";
        PackageLine_GTT: Record "BET FN Package Line" temporary;


    procedure SetPackageHeader(PackageHeader_PT: Record "BET FN Package Header")
    begin
        PackageHeader_GT := PackageHeader_PT;
    end;


    procedure CreateLines(PackageHeader_PT: Record "BET FN Package Header")
    var
        PackageLine_LT: Record "BET FN Package Line";
    begin
        //Menge pro EAN addieren
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if PackageLine_LT.Find('-') then begin
            repeat
                PackageLine_GTT.Reset();
                PackageLine_GTT.SetRange("Document No.", PackageLine_LT."Document No.");
                PackageLine_GTT.SetRange("EAN-Code", PackageLine_LT."EAN-Code");
                if not PackageLine_GTT.FindFirst then begin
                    PackageLine_GTT.Init();
                    PackageLine_GTT.TransferFields(PackageLine_LT);
                    PackageLine_GTT.Quantity := 0;
                    PackageLine_GTT.Insert();
                end;

                PackageLine_GTT.Quantity := PackageLine_GTT.Quantity + PackageLine_LT.Quantity;
                PackageLine_GTT.Modify();
            until PackageLine_LT.Next() = 0;
        end;
    end;
}

