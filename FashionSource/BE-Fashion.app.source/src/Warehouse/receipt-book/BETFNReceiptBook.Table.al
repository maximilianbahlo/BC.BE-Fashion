/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
table 5079390 "BET FN Receipt Book"
{
    //                   - Herkunftsbelegnr. für belegbezogene Warenannahme (Bestellung, Avis, Reklamation)
    //                   - Wareneingang aus Wareneingangsbuch errichten

    Caption = 'Receipt Book';
    DrillDownPageId = "BET FN Receipt Book List";
    LookupPageId = "BET FN Receipt Book List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Receipt Book" = rm,
                      tabledata "Purchase Header" = r,
                      tabledata "Sales Header" = r;

    fields
    {
        field(1; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
            ToolTip = 'Specifies the Receipt Date.';
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT."Receipt Book");
                    "No. Series" := '';
                end;
            end;
        }
        field(4; "Vendor/Customer No."; Code[20])
        {
            Caption = 'Vendor/Customer No.';
            TableRelation = if ("Vendor/Customer" = const(Vendor)) Vendor
            else
            if ("Vendor/Customer" = const(Customer)) Customer;
            ToolTip = 'Specifies the Vendor/Customer No.';
            trigger OnValidate()
            begin
                CalcFields(Name);
            end;
        }
        field(5; Name; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor/Customer No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Name.';
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(9; "Qty. Units Of Measure"; Decimal)
        {
            Caption = 'Qty. Units Of Measure';
            DecimalPlaces = 0 : 3;
            ToolTip = 'Specifies the Quantity Units Of Measure.';
        }
        field(10; "Units Of Measure"; Code[10])
        {
            Caption = 'Units Of Measure';
            TableRelation = "Unit of Measure";
            ToolTip = 'Specifies the Units Of Measure.';
        }
        field(11; "Receipt Qty."; Decimal)
        {
            Caption = 'Receipt Qty.';
            DecimalPlaces = 0 : 3;
            ToolTip = 'Specifies the Receipt Qty.';
        }
        field(12; Description; Code[20])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(13; "Hang/Lie Goods"; Option)
        {
            Caption = 'Hang/Lie Goods';
            InitValue = Lie;
            OptionCaption = 'Hang,Lie';
            OptionMembers = Hang,Lie;
            ToolTip = 'Specifies the Hang/Lie Goods.';
        }
        field(15; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,In Process,Finished';
            OptionMembers = Open,"In Process",Finished;
            ToolTip = 'Specifies the Status.';
            trigger OnValidate()
            begin
                if Status = Status::Finished then
                    "End Date" := WorkDate();
            end;
        }
        field(16; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(28; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Purchaser Code.';
        }
        field(29; Comment; Text[80])
        {
            Caption = 'Comment';
            ToolTip = 'Specifies the Comment.';
        }
        field(30; "Package Nos."; Text[80])
        {
            Caption = 'Package Nos.';
            ToolTip = 'Specifies the Package number-series.';
        }
        field(31; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date.';
        }
        field(32; "Shipping Agent Code"; Code[20])
        {
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code.';
        }
        field(33; Costs; Decimal)
        {
            Caption = 'Costs';
            ToolTip = 'Specifies the Costs.';
        }
        field(34; "Vendor/Customer"; Option)
        {
            Caption = 'Vendor/Debitor';
            OptionCaption = 'Vendor,Customer';
            OptionMembers = Vendor,Customer;
            ToolTip = 'Specifies the Vendor/Customer.';
        }
        field(35; Time; Time)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Time';
            Editable = false;
            ToolTip = 'Specifies the Time.';
        }
        field(36; "User ID"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'User ID';
            Editable = false;
            ToolTip = 'Specifies the User ID.';
        }
        field(37; "Source Document"; Enum "BET FN Rcpt Bk. Src. Doc. Type")
        {
            Caption = 'Source Document';
            ToolTip = 'Specifies the Source Document.';
        }
        field(38; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            TableRelation = if ("Source Document" = const("Purchase Order"),
                                "Vendor/Customer" = const(Vendor)) "Purchase Header"."No." where("Document Type" = const(Order),
                                                                                                "Buy-from Vendor No." = field("Vendor/Customer No."))
            else
            if ("Source Document" = const(Advice),
                                                                                                         "Vendor/Customer" = const(Vendor)) "BET FN Advice Header"."No." where("Buy-from Vendor No." = field("Vendor/Customer No."))
            else
            if ("Source Document" = const("Sales Return Order"),
                                                                                                                  "Vendor/Customer" = const(Customer)) "Sales Header"."No." where("Document Type" = const("Return Order"),
                                                                                                                                                                                 "Sell-to Customer No." = field("Vendor/Customer No."));
            ToolTip = 'Specifies the Source Document No.';
            trigger OnValidate()
            var
                AdviceHeader_LT: Record "BET FN Advice Header";
                PurchHeader_LT: Record "Purchase Header";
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
            if NoSeries.AreRelated(FashionSetup_GT."Receipt Book", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Receipt Book";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
        if "Receipt Date" = 0D then
            "Receipt Date" := WorkDate();
#pragma warning disable AL0432
        Time := Time();
        "User ID" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        ReceiptBook_GT: Record "BET FN Receipt Book";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    procedure AssistEdit(OldReceiptBook_PT: Record "BET FN Receipt Book"): Boolean
    begin
        ReceiptBook_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Receipt Book");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Receipt Book", OldReceiptBook_PT."No. Series",
           ReceiptBook_GT."No. Series")
        then begin
            Rec := ReceiptBook_GT;
            Rec."No." := NoSeries.GetNextNo(ReceiptBook_GT."No. Series");
            exit(true);
        end;

    end;

    procedure CreateWhseReceipt(var ReceiptBook_PT: Record "BET FN Receipt Book")
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
        PurchHeader_LT: Record "Purchase Header";
        SalesHeader_LT: Record "Sales Header";
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
        GetSourceDocInbound_LC: Codeunit "Get Source Doc. Inbound";
        IsHandled: Boolean;
    begin
        OnBeforeCreateWhseReceipt(ReceiptBook_PT, IsHandled);
        if IsHandled then
            exit;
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

