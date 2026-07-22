/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5594164 "BET FN MDE Package Stat. Det."
{
    Caption = 'MDE Package Statistic Detail';
    DataCaptionFields = "Document No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Line";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Package Line" = rmi;

    layout
    {
        area(Content)
        {
            repeater(Control1117300001)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour + '  ' + Rec."Colour Description" + '  ' + Rec."Size Run" + ' ' + Rec.Size)
                {
                    Caption = 'Variant Information';
                    ToolTip = 'Specifies information for colour and size.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                }
            }
        }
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
        TempPackageLine_GTT: Record "BET FN Package Line" temporary;

    /// <summary>
    /// CreateLines.
    /// </summary>
    /// <param name="PackageHeader_PT">Record "BET FN Package Header".</param>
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
                TempPackageLine_GTT.SetRange("GTIN Code", PackageLine_LT."GTIN Code");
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

