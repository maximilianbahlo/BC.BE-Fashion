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
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    QualityCheckSetup_GT.Get();
                    NoSeries.TestManual(QualityCheckSetup_GT."Quality Check Document Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Purchase Order No.';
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
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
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
            Caption = 'Creation Date';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(5; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Time.';
        }
        field(6; "Created By User"; Code[50])
        {
            Caption = 'Created By User';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating User.';
        }
        field(7; Finished; Boolean)
        {
            Caption = 'Finished';
            ToolTip = 'Specifies if the process is finished.';
        }
        field(8; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(9; "Finishing Date"; Date)
        {
            Caption = 'Finishing Date';
            ToolTip = 'Specifies the Finishing Date.';
        }
        field(10; "Finishing Time"; Time)
        {
            Caption = 'Finishing Time';
            ToolTip = 'Specifies the Finishing Time.';
        }
        field(11; "Finished by User"; Code[50])
        {
            Caption = 'Finished by User';
            ToolTip = 'Specifies the Finished by User.';
        }
        field(15; "First Shipment Date"; Date)
        {
            Caption = 'First Shipment Date';
            ToolTip = 'Specifies the First Shipment Date.';
        }
        field(16; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Buy-from Vendor No.';
        }
        field(18; "Posted Whse. Receipt No."; Code[20])
        {
            Caption = 'Posted Whse. Receipt No.';
        }
        field(19; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            ToolTip = 'Specifies the Whse. Receipt No.';
        }
        field(20; "Pre Measured"; Boolean)
        {
            Caption = 'Pre Measured';
            ToolTip = 'Specifies if Pre Measured.';
        }
        field(21; "Pre Measured by Code"; Code[20])
        {
            Caption = 'Pre Measured by Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Pre Measured by Code.';
        }
        field(22; "Pre Measured by Name"; Text[50])
        {

            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Pre Measured by Code")));
            Caption = 'Pre Measured by Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "QM Location Code"; Code[10])
        {
            Caption = 'QM Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the QM Location Code.';
        }
        field(26; "Target Location"; Code[10])
        {
            Caption = 'Target Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Target Location.';
        }
        field(28; "Qty. to QS Location"; Boolean)
        {
            Caption = 'Qty. to QS Location';
            InitValue = false;
        }
        field(29; "Transfer Order QM Qty. Created"; Boolean)
        {
            Caption = 'Transfer Order QM Qty. Created';
            ToolTip = 'Specifies if the Transfer Order for the QM-Quantity was created.';
        }
        field(30; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(31; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            Editable = false;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(32; "First Sales Shipment Date"; Date)
        {

            CalcFormula = min("Sales Line"."Shipment Date" where("Document Type" = const(Order),
                                                                  Type = const(Item),
                                                                  "No." = field("Item No."),
                                                                  "BET FN Order Type Variable" = filter('VORORDER' | 'SOFORT'),
                                                                  "Outstanding Quantity" = filter(> 0)));
            Caption = 'Shipment Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "First Customer Item No."; Code[20])
        {
            Caption = 'First Customer Item No.';
            Editable = false;
        }
        field(34; "QM Released Time"; Time)
        {
            Caption = 'QM Released Time';
        }
        field(35; "Factory No."; Code[20])
        {
            Caption = 'Factory No.';
            Description = 'beterna FD 09.03.17 Code50 < Code20';
            TableRelation = "BET FN Factories Assigned"."Factory No." where("Vendor No." = field("Buy-from Vendor No."));
            ToolTip = 'Specifies the Factory No.';
        }
        field(36; "Factory Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Factory No.")));
            Caption = 'Factory Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Factory Name.';
        }
        field(37; "Tech. Status Comment"; Text[80])
        {
            Caption = 'Tech. Status Comment';
            ToolTip = 'Specifies the Comment.';
        }
        field(38; "Quality Check Rating"; Code[10])
        {
            Caption = 'Quality Check Rating';
            TableRelation = "BET FN Quality Check Rating";
            ToolTip = 'Specifies the Quality Check Rating.';
        }
        field(39; "Quality Check Rating Descr."; Text[50])
        {

            CalcFormula = lookup("BET FN Quality Check Rating".Description where(Code = field("Quality Check Rating")));
            Caption = 'Quality Check Rating Descr.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quality Check Rating Description.';
        }
        field(40; "QM Blocked (Yes/No)"; Boolean)
        {
            Caption = 'QM Blocked (Yes/No)';
        }
        field(41; "QM Blocked Date"; Date)
        {
            Caption = 'QM Blocked Date';
        }
        field(42; "QM Blocked User"; Code[50])
        {
            Caption = 'QM Blocked User';
        }
        field(43; "QM Released (Yes/No)"; Boolean)
        {
            Caption = 'QM Released (Yes/No)';
            ToolTip = 'Specifies if QM Released (Yes/No).';
        }
        field(44; "QM Released Date"; Date)
        {
            Caption = 'QM Released Date';
            ToolTip = 'Specifies the QM Released Date.';
        }
        field(45; "QM Released User"; Code[50])
        {
            Caption = 'QM Released User';
            ToolTip = 'Specifies the QM Released User.';
        }
        field(47; "Agency No."; Code[20])
        {
            Caption = 'Agency No.';
            Description = 'beterna FD 09.03.17';
            TableRelation = "BET FN Agencies Assigned"."Agency No." where("Vendor No." = field("Buy-from Vendor No."));
            ToolTip = 'Specifies the Agency No.';
        }
        field(48; "Agency Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Agency No.")));
            Caption = 'Agency Name';
            Description = 'beterna FD 09.03.17';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agency Name.';
        }
        field(50; "Manually Created"; Boolean)
        {
            Caption = 'Manually Created';
        }
        field(80; FDim1; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim1" where("No." = field("Item No.")));
            CaptionClass = '12,1,1';
            Caption = 'FDim1';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(81; FDim2; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim2" where("No." = field("Item No.")));
            CaptionClass = '12,2,1';
            Caption = 'FDim2';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(82; FDim3; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim3" where("No." = field("Item No.")));
            CaptionClass = '12,3,1';
            Caption = 'FDim3';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(83; FDim4; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim4" where("No." = field("Item No.")));
            CaptionClass = '12,4,1';
            Caption = 'FDim4';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(84; FDim5; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim5" where("No." = field("Item No.")));
            CaptionClass = '12,5,1';
            Caption = 'FDim5';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(85; FDim6; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim6" where("No." = field("Item No.")));
            CaptionClass = '12,6,1';
            Caption = 'FDim6';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(86; FDim7; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim7" where("No." = field("Item No.")));
            CaptionClass = '12,7,1';
            Caption = 'FDim7';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(87; FDim8; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim8" where("No." = field("Item No.")));
            CaptionClass = '12,8,1';
            Caption = 'FDim8';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(88; FDim9; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim9" where("No." = field("Item No.")));
            CaptionClass = '12,9,1';
            Caption = 'FDim9';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(89; FDim10; Code[20])
        {

            CalcFormula = lookup(Item."BET FN FDim10" where("No." = field("Item No.")));
            CaptionClass = '12,10,1';
            Caption = 'FDim10';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "At least one piece is blocked"; Boolean)
        {

            CalcFormula = exist("BET FN Quality Check Line" where("Document No." = field("No."),
                                                            Released = const(false)));
            Caption = 'At least one piece is blocked';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies if at least one item is blocked.';
        }
        field(101; "Total Qty. Received"; Decimal)
        {

            CalcFormula = sum("BET FN Quality Check Line"."Qty. Received" where("Document No." = field("No.")));
            Caption = 'Total Qty. Received';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Qty. Received.';
        }
        field(102; "Quality Check Qty."; Decimal)
        {

            CalcFormula = sum("BET FN Quality Check Line".Quantity where("Document No." = field("No.")));
            Caption = 'Quality Check Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quality Check Qty.';
        }
        field(103; "Short Comment"; Text[100])
        {

            CalcFormula = lookup("BET FN Quality Check Line"."Short Comment" where("Document No." = field("No."),
                                                                             "Short Comment" = filter(<> '')));
            Caption = 'Short Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Release Reason"; Code[10])
        {

            CalcFormula = max("BET FN Quality Check Line"."Release Reason" where("Document No." = field("No.")));
            Caption = 'Release Reason';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "Withdrawal exists"; Boolean)
        {

            CalcFormula = exist("BET FN Quality Check Line" where("Document No." = field("No.")));
            Caption = 'Withdrawal exists';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Withdrawal exists.';
        }
        field(106; "Comments Exists"; Boolean)
        {

            CalcFormula = exist("BET FN Quality Check Cmt Ln" where("No." = field("No."),
                                                                    "Document Line No." = const(0)));
            Caption = 'Comments Exists';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies if comments exist.';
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
            if NoSeries.AreRelated(QualityCheckSetup_GT."Quality Check Document Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := QualityCheckSetup_GT."Quality Check Document Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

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
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(): Boolean
    begin
        QualityCheckSetup_GT.Get();
        QualityCheckSetup_GT.TestField("Quality Check Document Nos.");
        if NoSeries.LookupRelatedNoSeries(QualityCheckSetup_GT."Quality Check Document Nos.", xRec."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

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

    procedure Navigate()
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc("Finishing Date", "No."); //"Finishing Date"
        NavigateForm.Run();
    end;
}

