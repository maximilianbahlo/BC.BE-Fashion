/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407590 "BET FN Quality Check Header"
{
    // BEDAV DAN 21.10.16 #766 Item Description von 30 auf 50 geändert
    // beterna FD 09.03.17 #867 Agenturverwaltung
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 8 No. Series

    Caption = 'Quality Check Header';
    DataCaptionFields = "No.", "Order No.", "Item No.";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    QualityCheckSetup_GT.Get();
                    NoSeriesMgt_GC.TestManual(QualityCheckSetup_GT."Quality Check Document Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));

            trigger OnValidate()
            var
                PurchHeader_LT: Record "Purchase Header";
                Vendor_LT: Record Vendor;
            begin
                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, "Order No.") then begin
                    "Buy-from Vendor No." := PurchHeader_LT."Buy-from Vendor No.";

                    Vendor_LT.Get(PurchHeader_LT."Buy-from Vendor No.");
                    "Vendor Name" := Vendor_LT.Name;
                end;
            end;
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if Item_LT.Get("Item No.") then
                    GetFirstShipmentDate(Rec);
            end;
        }
        field(4; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(5; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
        }
        field(6; "Created By User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created By User';
        }
        field(7; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
        }
        field(8; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(9; "Finishing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Finishing Date';
        }
        field(10; "Finishing Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Finishing Time';
        }
        field(11; "Finished by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Finished by User';
        }
        field(15; "First Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Shipment Date';
        }
        field(16; "Buy-from Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
        }
        field(18; "Posted Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whse. Receipt No.';
        }
        field(19; "Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
        }
        field(20; "Pre Measured"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Pre Measured';
        }
        field(21; "Pre Measured by Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Pre Measured by Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(22; "Pre Measured by Name"; Text[50])
        {

            CalcFormula = Lookup("Salesperson/Purchaser".Name WHERE(Code = FIELD("Pre Measured by Code")));
            Caption = 'Pre Measured by Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "QM Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'QM Location Code';
            TableRelation = Location;
        }
        field(26; "Target Location"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Target Location';
            TableRelation = Location;
        }
        field(28; "Qty. to QS Location"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to QS Location';
            InitValue = false;
        }
        field(29; "Transfer Order QM Qty. Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Order QM Qty. Created';
        }
        field(30; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "Vendor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Name';
            Editable = false;
            TableRelation = Vendor;
        }
        field(32; "First Sales Shipment Date"; Date)
        {

            CalcFormula = Min("Sales Line"."Shipment Date" WHERE("Document Type" = CONST(Order),
                                                                  Type = CONST(Item),
                                                                  "No." = FIELD("Item No."),
                                                                  "BET FN Order Type Variable" = FILTER('VORORDER' | 'SOFORT'),
                                                                  "Outstanding Quantity" = FILTER(> 0)));
            Caption = 'Shipment Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "First Customer Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'First Customer Item No.';
            Editable = false;
        }
        field(34; "QM Released Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'QM Released Time';
        }
        field(35; "Factory No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory No.';
            Description = 'beterna FD 09.03.17 Code50 < Code20';
            TableRelation = "BET FN Factories Assigned"."Factory No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(36; "Factory Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Factory No.")));
            Caption = 'Factory Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(37; "Tech. Status Comment"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Tech. Status Comment';
        }
        field(38; "Quality Check Rating"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Rating';
            TableRelation = "BET FN Quality Check Rating";
        }
        field(39; "Quality Check Rating Descr."; Text[50])
        {

            CalcFormula = Lookup("BET FN Quality Check Rating".Description WHERE(Code = FIELD("Quality Check Rating")));
            Caption = 'Quality Check Rating Descr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "QM Blocked (Yes/No)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'QM Blocked (Yes/No)';
        }
        field(41; "QM Blocked Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'QM Blocked Date';
        }
        field(42; "QM Blocked User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'QM Blocked User';
        }
        field(43; "QM Released (Yes/No)"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'QM Released (Yes/No)';
        }
        field(44; "QM Released Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'QM Released Date';
        }
        field(45; "QM Released User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'QM Released User';
        }
        field(47; "Agency No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency No.';
            Description = 'beterna FD 09.03.17';
            TableRelation = "BET FN Agencies Assigned"."Agency No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(48; "Agency Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Agency No.")));
            Caption = 'Agency Name';
            Description = 'beterna FD 09.03.17';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50; "Manually Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manually Created';
        }
        field(80; FDim1; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim1" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,1,1';
            Caption = 'FDim1';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(81; FDim2; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim2" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,2,1';
            Caption = 'FDim2';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(82; FDim3; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim3" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,3,1';
            Caption = 'FDim3';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(83; FDim4; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim4" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,4,1';
            Caption = 'FDim4';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(84; FDim5; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim5" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,5,1';
            Caption = 'FDim5';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(85; FDim6; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim6" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,6,1';
            Caption = 'FDim6';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(86; FDim7; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim7" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,7,1';
            Caption = 'FDim7';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(87; FDim8; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim8" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,8,1';
            Caption = 'FDim8';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(88; FDim9; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim9" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,9,1';
            Caption = 'FDim9';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(89; FDim10; Code[20])
        {

            CalcFormula = Lookup(Item."BET FN FDim10" WHERE("No." = FIELD("Item No.")));
            CaptionClass = '12,10,1';
            Caption = 'FDim10';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "At least one piece is blocked"; Boolean)
        {

            CalcFormula = Exist("BET FN Quality Check Line" WHERE("Document No." = FIELD("No."),
                                                            Released = CONST(false)));
            Caption = 'At least one piece is blocked';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Total Qty. Received"; Decimal)
        {

            CalcFormula = Sum("BET FN Quality Check Line"."Qty. Received" WHERE("Document No." = FIELD("No.")));
            Caption = 'Total Qty. Received';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Quality Check Qty."; Decimal)
        {

            CalcFormula = Sum("BET FN Quality Check Line".Quantity WHERE("Document No." = FIELD("No.")));
            Caption = 'Quality Check Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Short Comment"; Text[100])
        {

            CalcFormula = Lookup("BET FN Quality Check Line"."Short Comment" WHERE("Document No." = FIELD("No."),
                                                                             "Short Comment" = FILTER(<> '')));
            Caption = 'Short Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Release Reason"; Code[10])
        {

            CalcFormula = Max("BET FN Quality Check Line"."Release Reason" WHERE("Document No." = FIELD("No.")));
            Caption = 'Release Reason';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "Withdrawal exists"; Boolean)
        {

            CalcFormula = Exist("BET FN Quality Check Line" WHERE("Document No." = FIELD("No.")));
            Caption = 'Withdrawal exists';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Comments Exists"; Boolean)
        {

            CalcFormula = Exist("BET FN Quality Check Cmt Ln" WHERE("No." = FIELD("No."),
                                                                    "Document Line No." = CONST(0)));
            Caption = 'Comments Exists';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        QualityCheckLine_LT: Record "BET FN Quality Check Line";
    begin
        QualityCheckLine_LT.Reset();
        QualityCheckLine_LT.SetRange("Document No.", "No.");
        QualityCheckLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            QualityCheckSetup_GT.Get();
            QualityCheckSetup_GT.TestField("Quality Check Document Nos.");
            NoSeriesMgt_GC.InitSeries(QualityCheckSetup_GT."Quality Check Document Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
        end;

        "Creation Date" := WorkDate();
        "Creation Time" := Time();
        "Created By User" := UserId();

        GetFirstShipmentDate(Rec);
    end;

    trigger OnModify()
    begin
        TestField(Finished, false);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        QualityCheckSetup_GT: Record "BET FN Quality Check Setup";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    [Scope('OnPrem')]
    procedure AssistEdit(): Boolean
    begin
        QualityCheckSetup_GT.Get();
        QualityCheckSetup_GT.TestField("Quality Check Document Nos.");
        if NoSeriesMgt_GC.SelectSeries(QualityCheckSetup_GT."Quality Check Document Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesMgt_GC.SetSeries("No.");
            exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure Finish(var QualityCheckHeader_PT: Record "BET FN Quality Check Header")
    var
        WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
    begin
        Clear(WhseReceiptQualityMgt_LC);
        WhseReceiptQualityMgt_LC.FinishQualityCheckDocument(QualityCheckHeader_PT);
    end;

    local procedure GetFirstShipmentDate(var QualityCheckHeader_PT: Record "BET FN Quality Check Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        if (QualityCheckHeader_PT."First Shipment Date" = 0D) and (QualityCheckHeader_PT."Item No." <> '') then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("Document Type", Type, "No.", "BET FN Size Run", "BET FN Colour", "Shipment Date");
            SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", QualityCheckHeader_PT."Item No.");
            SalesLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
            if SalesLine_LT.FindFirst() then
                QualityCheckHeader_PT."First Shipment Date" := SalesLine_LT."Shipment Date";
        end;
    end;

    [Scope('OnPrem')]
    procedure Navigate()
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc("Finishing Date", "No."); //"Finishing Date"
        NavigateForm.Run();
    end;
}

