/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
table 5079390 "BET FN Receipt Book"
{
    // BEDAV LT 27.07.09 Vendor Name 30->50
    // BEDAV FD 17.12.15 - Feldname Feld 4 von "Vendor No." auf "Vendor/Customer No." geändert
    //                   - Herkunftsbelegnr. für belegbezogene Warenannahme (Bestellung, Avis, Reklamation)
    //                   - Wareneingang aus Wareneingangsbuch errichten
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 25.07.19 - Code-Isolierung: Fkt. aus COD5701 in COD5138703 ausgelagert, Funktionsaufruf angepasst
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 6 No. Series

    Caption = 'Receipt Book';
    DrillDownPageID = "BET FN Receipt Book List";
    LookupPageID = "BET FN Receipt Book List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Receipt Date';
        }
        field(2; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgmt_GC.TestManual(FashionSetup_GT."Receipt Book");
                    "No. Series" := '';
                end;
            end;
        }
        field(4; "Vendor/Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor/Customer No.';
            Description = 'FD 17.12.15 Feldname wg. Customer';
            TableRelation = if ("Vendor/Customer" = CONST(Vendor)) Vendor
            else
            if ("Vendor/Customer" = CONST(Customer)) Customer;

            trigger OnValidate()
            begin
                CalcFields(Name);
            end;
        }
        field(5; Name; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor/Customer No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(9; "Qty. Units Of Measure"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Units Of Measure';
            DecimalPlaces = 0 : 3;
        }
        field(10; "Units Of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Units Of Measure';
            TableRelation = "Unit of Measure";
        }
        field(11; "Receipt Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Receipt Qty.';
            DecimalPlaces = 0 : 3;
        }
        field(12; Description; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(13; "Hang/Lie Goods"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Hang/Lie Goods';
            InitValue = Lie;
            OptionCaption = 'Hang,Lie';
            OptionMembers = Hang,Lie;
        }
        field(15; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,In Process,Finished';
            OptionMembers = Open,"In Process",Finished;

            trigger OnValidate()
            begin
                if Status = Status::Finished then
                    "End Date" := WorkDate();
            end;
        }
        field(16; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(28; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(29; Comment; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
        }
        field(30; "Package Nos."; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Package Nos.';
        }
        field(31; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(32; "Shipping Agent Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(33; Costs; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Costs';
        }
        field(34; "Vendor/Customer"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor/Debitor';
            Description = 'USC 13.04.11 Field Name, OptionString';
            OptionCaption = 'Vendor,Customer';
            OptionMembers = Vendor,Customer;
        }
        field(35; Time; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time';
            Editable = false;
        }
        field(36; "User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'User ID';
            Editable = false;
        }
        field(37; "Source Document"; Enum "BET FN Rcpt Bk. Src. Doc. Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
            Description = 'FD 17.12.15 SM';

        }
        field(38; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
            Description = 'FD 17.12.15 SM';
            TableRelation = if ("Source Document" = CONST("Purchase Order"),
                                "Vendor/Customer" = CONST(Vendor)) "Purchase Header"."No." WHERE("Document Type" = CONST(Order),
                                                                                                "Buy-from Vendor No." = FIELD("Vendor/Customer No."))
            else
            if ("Source Document" = CONST(Advice),
                                                                                                         "Vendor/Customer" = CONST(Vendor)) "BET FN Advice Header"."No." WHERE("Buy-from Vendor No." = FIELD("Vendor/Customer No."))
            else
            if ("Source Document" = CONST("Sales Return Order"),
                                                                                                                  "Vendor/Customer" = CONST(Customer)) "Sales Header"."No." WHERE("Document Type" = CONST("Return Order"),
                                                                                                                                                                                 "Sell-to Customer No." = FIELD("Vendor/Customer No."));

            trigger OnValidate()
            var
                PurchHeader_LT: Record "Purchase Header";
                AdviceHeader_LT: Record "BET FN Advice Header";
                SalesHeader_LT: Record "Sales Header";
            begin
                if "Vendor/Customer No." = '' then
                    case "Source Document" of
                        "Source Document"::"Purchase Order":
                            begin
                                PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, "Source Document No.");
                                "Vendor/Customer" := "Vendor/Customer"::Vendor;
                                "Vendor/Customer No." := PurchHeader_LT."Buy-from Vendor No.";
                                "Location Code" := PurchHeader_LT."Location Code";
                            end;
                        "Source Document"::Advice:
                            begin
                                AdviceHeader_LT.Get("Source Document No.");
                                "Vendor/Customer" := "Vendor/Customer"::Vendor;
                                "Vendor/Customer No." := AdviceHeader_LT."Buy-from Vendor No.";
                                "Location Code" := AdviceHeader_LT."Target Location Code";
                            end;
                        "Source Document"::"Sales Return Order":
                            begin
                                SalesHeader_LT.Get(SalesHeader_LT."Document Type"::"Return Order", "Source Document No.");
                                "Vendor/Customer" := "Vendor/Customer"::Customer;
                                "Vendor/Customer No." := SalesHeader_LT."Sell-to Customer No.";
                                "Location Code" := SalesHeader_LT."Location Code";
                            end;
                    end;
            end;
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

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField("Receipt Book");
            NoSeriesMgmt_GC.InitSeries(FashionSetup_GT."Receipt Book", xRec."No. Series", 0D, "No.", "No. Series");
        end;
        if "Receipt Date" = 0D then
            "Receipt Date" := WorkDate();
        Time := Time();
        "User ID" := UserId();
    end;

    var
        ReceiptBook_GT: Record "BET FN Receipt Book";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(OldReceiptBook_PT: Record "BET FN Receipt Book"): Boolean
    begin
        ReceiptBook_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Receipt Book");
        if NoSeriesMgmt_GC.SelectSeries(FashionSetup_GT."Receipt Book", OldReceiptBook_PT."No. Series",
           ReceiptBook_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Receipt Book");
            NoSeriesMgmt_GC.SetSeries(ReceiptBook_GT."No.");
            Rec := ReceiptBook_GT;
            exit(true);
        end;

    end;

    procedure CreateWhseReceipt(var ReceiptBook_PT: Record "BET FN Receipt Book")
    var
        PurchHeader_LT: Record "Purchase Header";
        SalesHeader_LT: Record "Sales Header";
        AdviceHeader_LT: Record "BET FN Advice Header";
        GetSourceDocInbound_LC: Codeunit "Get Source Doc. Inbound";
        GetSourceDocInboundFunc_LC: Codeunit "BET FN Get Src Doc Inbnd Func";
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeCreateWhseReceipt(ReceiptBook_PT, IsHandled);
        if IsHandled then
            exit;

        // BEDAV FD 17.12.15
        ReceiptBook_PT.TestField("Source Document No.");

        case ReceiptBook_PT."Source Document" of
            ReceiptBook_PT."Source Document"::Advice:
                begin
                    AdviceHeader_LT.Get(ReceiptBook_PT."Source Document No.");
                    AdviceMgt_LC.CreateWhsReceiptFromAdviceOrder(AdviceHeader_LT, true);
                end;
            ReceiptBook_PT."Source Document"::"Purchase Order":
                begin
                    PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, ReceiptBook_PT."Source Document No.");
                    GetSourceDocInbound_LC.CreateFromPurchOrder(PurchHeader_LT);
                end;
            ReceiptBook_PT."Source Document"::"Sales Return Order":
                begin
                    SalesHeader_LT.Get(SalesHeader_LT."Document Type"::"Return Order", ReceiptBook_PT."Source Document No.");
                    GetSourceDocInbound_LC.CreateFromSalesReturnOrder(SalesHeader_LT);
                end;
            else
                exit;
        end;

        if ReceiptBook_PT.Status < ReceiptBook_PT.Status::"In Process" then begin
            ReceiptBook_PT.Status := ReceiptBook_PT.Status::"In Process";
            ReceiptBook_PT.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateWhseReceipt(var ReceiptBook_PT: Record "BET FN Receipt Book"; var IsHandled: Boolean)
    begin
    end;
}

