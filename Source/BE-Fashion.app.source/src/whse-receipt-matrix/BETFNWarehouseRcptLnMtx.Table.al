/// <summary>
/// [whse-receipt-matrix]
/// Modules: 
/// </summary>
table 5079280 "BET FN Warehouse Rcpt Ln Mtx"
{
    // BEDAV   USC 13.02.13 Function SetStyle
    // BEDAV   USC 22.07.15 Item Description: Text30 => Text50
    // BEDAV   USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV   CLI 28.01.16 Felder hinzugefügt
    //                         14      Colour Description               Text 50
    //                         15      Vendor Colour Code               Code 35
    //                         16      Vendor Colour Description        Text 50
    // beterna ROP 12.06.18 - #1141, Field 220..239

    Caption = 'Warehouse Receipt Line Matrix';
    DataCaptionFields = "Item No.";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(4; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Size,Receipt,Outstanding,Ordered,To Receive';
            OptionMembers = Size,Receipt,Outstanding,Ordered,"To Receive";
        }
        field(5; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(6; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(7; "Item Category Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
        }
        field(8; "Location Filter Text"; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Filter';
        }
        field(9; "Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(10; Text; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(11; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(12; "Warehouse Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(13; "Location Name"; Text[100])
        {

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(15; "Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            NotBlank = true;
            //This property is currently not supported
            //TestTableRelation = false;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;
        }
        field(16; "Vendor Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
        }
        field(53; "Assigned Receipt Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
            Editable = false;
        }
        field(90; Total; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total';
            Editable = false;
        }
        field(91; "Total Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;
        }
        field(94; "Attached to"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to';
        }
        field(100; "Document Class"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Class';
            OptionCaption = 'Outbound,Inbound';
            OptionMembers = Outbound,Inbound;
        }
        field(101; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            OptionCaption = '0,1,2,3,4,5,6';
            OptionMembers = "0","1","2","3","4","5","6";
        }
        field(102; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Doument No.';
        }
        field(200; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 1", FieldNo("Field 1"));
            end;
        }
        field(201; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 2", FieldNo("Field 2"));
            end;
        }
        field(202; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 3", FieldNo("Field 3"));
            end;
        }
        field(203; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 4", FieldNo("Field 4"));
            end;
        }
        field(204; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 5", FieldNo("Field 5"));
            end;
        }
        field(205; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 6", FieldNo("Field 6"));
            end;
        }
        field(206; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 7", FieldNo("Field 7"));
            end;
        }
        field(207; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 8", FieldNo("Field 8"));
            end;
        }
        field(208; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 9", FieldNo("Field 9"));
            end;
        }
        field(209; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 10", FieldNo("Field 10"));
            end;
        }
        field(210; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 11", FieldNo("Field 11"));
            end;
        }
        field(211; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 12", FieldNo("Field 12"));
            end;
        }
        field(212; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 13", FieldNo("Field 13"));
            end;
        }
        field(213; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 14", FieldNo("Field 14"));
            end;
        }
        field(214; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 15", FieldNo("Field 15"));
            end;
        }
        field(215; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 16", FieldNo("Field 16"));
            end;
        }
        field(216; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 17", FieldNo("Field 17"));
            end;
        }
        field(217; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 18", FieldNo("Field 18"));
            end;
        }
        field(218; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 19", FieldNo("Field 19"));
            end;
        }
        field(219; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 20", FieldNo("Field 20"));
            end;
        }
        field(220; "Field 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 21", FieldNo("Field 21"));
            end;
        }
        field(221; "Field 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 22", FieldNo("Field 22"));
            end;
        }
        field(222; "Field 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 23", FieldNo("Field 23"));
            end;
        }
        field(223; "Field 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 24", FieldNo("Field 24"));
            end;
        }
        field(224; "Field 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 25", FieldNo("Field 25"));
            end;
        }
        field(225; "Field 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 26", FieldNo("Field 26"));
            end;
        }
        field(226; "Field 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 27", FieldNo("Field 27"));
            end;
        }
        field(227; "Field 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 28", FieldNo("Field 28"));
            end;
        }
        field(228; "Field 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 29", FieldNo("Field 29"));
            end;
        }
        field(229; "Field 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 30", FieldNo("Field 30"));
            end;
        }
        field(230; "Field 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 31", FieldNo("Field 31"));
            end;
        }
        field(231; "Field 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 32", FieldNo("Field 32"));
            end;
        }
        field(232; "Field 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 33", FieldNo("Field 33"));
            end;
        }
        field(233; "Field 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 34", FieldNo("Field 34"));
            end;
        }
        field(234; "Field 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 35", FieldNo("Field 35"));
            end;
        }
        field(235; "Field 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 36", FieldNo("Field 36"));
            end;
        }
        field(236; "Field 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 37", FieldNo("Field 37"));
            end;
        }
        field(237; "Field 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 38", FieldNo("Field 38"));
            end;
        }
        field(238; "Field 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 39", FieldNo("Field 39"));
            end;
        }
        field(239; "Field 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';

            trigger OnValidate()
            begin
                ProcessInput(Rec, "Field 40", FieldNo("Field 40"));
            end;
        }
        field(500; "Skip Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Skip Line';
        }
    }

    keys
    {
        key(Key1; "Warehouse Receipt No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document Class", "Document Type", "Document No.", "Item No.", "Size Run", Colour, "Line No.")
        {
        }
        key(Key3; "Document Class", "Document Type", "Document No.", "Item No.", "Size Run", Colour, "Line Type", Date, "Line No.")
        {
        }
        key(Key4; "Document Class", "Document Type", "Document No.", "Item No.", "Size Run", Colour, Date, "Line Type", "Line No.")
        {
        }
        key(Key5; "Warehouse Receipt No.", "Skip Line")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not possible.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        TempPurchaseHeaderBuffer_GTT: Record "Purchase Header" temporary;

    [Scope('OnPrem')]
    procedure ProcessInput(var WarehouseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"; var Code_P: Code[20]; FieldNo_P: Integer)
    var
        WhseReceiptLineMatrixMgmt_LC: Codeunit "BET FN Whse Rcpt Ln Mtx Mgt";
    begin
        // Verarbeite Eingabe
        WarehouseReceiptLineMatrix_PT."Total Quantity" := WhseReceiptLineMatrixMgmt_LC.CalculateSum(WarehouseReceiptLineMatrix_PT);
        if WarehouseReceiptLineMatrix_PT."Line Type" in [WarehouseReceiptLineMatrix_PT."Line Type"::Receipt,
                                                         WarehouseReceiptLineMatrix_PT."Line Type"::"To Receive"]
        then
            WhseReceiptLineMatrixMgmt_LC.CalculateOutstanding(WarehouseReceiptLineMatrix_PT, Code_P, FieldNo_P);
    end;

    [Scope('OnPrem')]
    procedure ReleaseOpenedPurchDocs()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        ReleasePurchDoc_LC: Codeunit "Release Purchase Document";
    begin
        TempPurchaseHeaderBuffer_GTT.Reset();
        if TempPurchaseHeaderBuffer_GTT.Find('-') then
            repeat
                PurchaseHeader_LT.Get(TempPurchaseHeaderBuffer_GTT."Document Type", TempPurchaseHeaderBuffer_GTT."No.");
                ReleasePurchDoc_LC.Run(PurchaseHeader_LT);
            until TempPurchaseHeaderBuffer_GTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckInsertedLinesForDelete()
    var
        PurchaseLine_LT: Record "Purchase Line";
        TempPurchaseLineBuffer_LTT: Record "Purchase Line" temporary;
    begin
        TempPurchaseLineBuffer_LTT.Reset();
        if TempPurchaseLineBuffer_LTT.Find('-') then
            repeat
                if PurchaseLine_LT.Get(TempPurchaseLineBuffer_LTT."Document Type", TempPurchaseLineBuffer_LTT."Document No.", TempPurchaseLineBuffer_LTT."Line No.")
                  and (PurchaseLine_LT.Quantity = 0)
                then
                    PurchaseLine_LT.Delete(true)
            until TempPurchaseLineBuffer_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetStyle(WhseReceiptLineMatrix_PT: Record "BET FN Warehouse Rcpt Ln Mtx"): Text
    begin
        // BEDAV USC 13.02.13
        case WhseReceiptLineMatrix_PT."Line Type" of
            WhseReceiptLineMatrix_PT."Line Type"::Receipt:
                exit('Favorable');           // green + bold
            WhseReceiptLineMatrix_PT."Line Type"::"To Receive":
                exit('StrongAccent');   // blue + bold
            WhseReceiptLineMatrix_PT."Line Type"::Outstanding:
                exit('Attention');       // red + italic
            WhseReceiptLineMatrix_PT."Line Type"::Size:
                exit('Strong');                 // bold
        end;
        exit('Standard');
    end;
}

