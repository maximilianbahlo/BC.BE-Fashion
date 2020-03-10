page 5407515 "Scanpage Pack. Statistic Det."
{
    Caption = 'Scanpage Pack. Statistic Det.';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "Package Line";

    layout
    {
        area(content)
        {
            group(Control1117300001)
            {
                ShowCaption = false;
                field(InputWS_N; PackageHeader_GT."No.")
                {
                    Caption = 'Package No.';
                    Editable = false;
                    TableRelation = "Package Header";
                }
            }
            repeater(Control1119402001)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Colour; Colour + '  ' + "Colour Description")
                {
                    Caption = 'Colour';
                }
                field("Size Run"; "Size Run")
                {
                    Visible = false;
                }
                field(Size; Size)
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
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
        PackageHeader_GT: Record "Package Header";
        PackageLine_GTT: Record "Package Line" temporary;

    [Scope('OnPrem')]
    procedure SetPackageHeader(PackageHeader_PT: Record "Package Header")
    begin
        PackageHeader_GT := PackageHeader_PT;
    end;

    [Scope('OnPrem')]
    procedure CreateLines(PackageHeader_PT: Record "Package Header")
    var
        PackageLine_LT: Record "Package Line";
    begin
        //Menge pro EAN addieren
        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if PackageLine_LT.Find('-') then
            repeat
                PackageLine_GTT.Reset();
                PackageLine_GTT.SetRange("Document No.", PackageLine_LT."Document No.");
                PackageLine_GTT.SetRange("EAN-Code", PackageLine_LT."EAN-Code");
                if not PackageLine_GTT.FindFirst() then begin
                    PackageLine_GTT.Init();
                    PackageLine_GTT.TransferFields(PackageLine_LT);
                    PackageLine_GTT.Quantity := 0;
                    PackageLine_GTT.Insert();
                end;

                PackageLine_GTT.Quantity := PackageLine_GTT.Quantity + PackageLine_LT.Quantity;
                PackageLine_GTT.Modify();
            until PackageLine_LT.Next() = 0;
    end;
}

