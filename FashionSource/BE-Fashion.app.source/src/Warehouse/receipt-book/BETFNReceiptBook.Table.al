/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
table 5079390 "BET FN Receipt Book"
{
    Caption = 'Receipt Book';
    DrillDownPageId = "BET FN Receipt Book List";
    LookupPageId = "BET FN Receipt Book List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Advice Header" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Receipt Book" = m,
        tabledata "Purchase Header" = r,
        tabledata "Sales Header" = r;

    fields
    {
        field(1; "Receipt Date"; Date)
        {
            Caption = 'Receipt Date';
            ToolTip = 'Specifies the date when the delivery has been received.';
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No. of the Receipt Book.';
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
            ToolTip = 'Specifies the No. of the Vendor/Customer who is associated with this receipt.';

            trigger OnValidate()
            begin
                if "Vendor/Customer No." <> xRec."Vendor/Customer No." then
                    RetrieveCustVendName();
            end;
        }
        field(5; Name; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor/Customer No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Name.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37887 Pending removal - Replace by field "Vendor/Customer Name" (will be removed in [30])';
            ObsoleteTag = '28.2';
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            ToolTip = 'Specifies the No. Series of the Receipt Book.';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(7; "Vendor/Customer Name"; Text[100])
        {
            AccessByPermission = tabledata Vendor = R;
            Caption = 'Vendor/Customer Name';
            ToolTip = 'Specifies the Name of the Customer or Vendor associated with this receipt.';
            Editable = false;
        }
        field(9; "Qty. Units Of Measure"; Decimal)
        {
            Caption = 'Qty. Units Of Measure';
            DecimalPlaces = 0 : 3;
            ToolTip = 'Specifies the total quantity of received Units Of Measure.';
        }
        field(10; "Units Of Measure"; Code[10])
        {
            Caption = 'Units Of Measure';
            TableRelation = "Unit of Measure";
            ToolTip = 'Specifies the Units Of Measure for the receipt.';
        }
        field(11; "Receipt Qty."; Decimal)
        {
            Caption = 'Receipt Qty.';
            DecimalPlaces = 0 : 3;
            ToolTip = 'Specifies the received quantity.';
        }
        field(12; Description; Code[20])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the receipt.';
        }
        field(13; "Hang/Lie Goods"; Option)
        {
            Caption = 'Hang/Lie Goods';
            InitValue = Lie;
            OptionCaption = 'Hang,Lie';
            OptionMembers = Hang,Lie;
            ToolTip = 'Specifies whether the received goods are hung or lying.';
        }
        field(15; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,In Process,Finished';
            OptionMembers = Open,"In Process",Finished;
            ToolTip = 'Specifies the processing status of the receipt.';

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
            ToolTip = 'Specifies the receiving Location Code.';
        }
        field(28; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the code of the purchaser who is responsible for the receipt.';
        }
        field(29; Comment; Text[80])
        {
            Caption = 'Comment';
            ToolTip = 'Specifies a free comment.';
        }
        field(30; "Package Nos."; Text[80])
        {
            Caption = 'Package Nos.';
            ToolTip = 'Specifies a short list of received packages.';
        }
        field(31; "End Date"; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies when the receipt book has been finished.';
        }
        field(32; "Shipping Agent Code"; Code[20])
        {
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code which is responsible for the delivery.';
        }
        field(33; Costs; Decimal)
        {
            Caption = 'Costs';
            ToolTip = 'Specifies the costs associated with the receipt.';
        }
        field(34; "Vendor/Customer"; Option)
        {
            Caption = 'Vendor/Debitor';
            OptionCaption = 'Vendor,Customer';
            OptionMembers = Vendor,Customer;
            ToolTip = 'Specifies whether the receipt is associated with a Vendor or a Customer.';

            trigger OnValidate()
            begin
                if "Vendor/Customer" <> xRec."Vendor/Customer" then
                    Validate("Vendor/Customer No.", '');
            end;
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
            ToolTip = 'Specifies the type of the source document.';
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
            ToolTip = 'Specifies the Source Document No. of the receipt.';

            trigger OnValidate()
            var
                AdviceHeader_LT: Record "BET FN Advice Header";
                PurchHeader_LT: Record "Purchase Header";
                SalesHeader_LT: Record "Sales Header";
            begin
                case "Source Document" of
                    "Source Document"::"Purchase Order":
                        begin
                            PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, "Source Document No.");
                            "Source Type" := Database::"Purchase Line";
                            "Source Subtype" := PurchHeader_LT."Document Type";
                            "Vendor/Customer" := "Vendor/Customer"::Vendor;
                            Validate("Vendor/Customer No.", PurchHeader_LT."Buy-from Vendor No.");
                            "Location Code" := PurchHeader_LT."Location Code";
                        end;
                    "Source Document"::Advice:
                        begin
                            AdviceHeader_LT.Get("Source Document No.");
                            "Source Type" := Database::"BET FN Advice Line";
                            "Vendor/Customer" := "Vendor/Customer"::Vendor;
                            Validate("Vendor/Customer No.", AdviceHeader_LT."Buy-from Vendor No.");
                            "Location Code" := AdviceHeader_LT."Target Location Code";
                        end;
                    "Source Document"::"Sales Return Order":
                        begin
                            SalesHeader_LT.Get(SalesHeader_LT."Document Type"::"Return Order", "Source Document No.");
                            "Source Type" := Database::"Sales Line";
                            "Source Subtype" := SalesHeader_LT."Document Type";
                            "Vendor/Customer" := "Vendor/Customer"::Customer;
                            Validate("Vendor/Customer No.", SalesHeader_LT."Sell-to Customer No.");
                            "Location Code" := SalesHeader_LT."Location Code";
                        end;
                end;
            end;
        }
        field(39; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the source type of the receipt.';
            Editable = false;
        }
        field(40; "Source Subtype"; Enum "Receipt Source Subtype")
        {
            Caption = 'Source Subtype';
            ToolTip = 'Specifies the source subtype of the receipt source document.';
            Editable = false;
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

    local procedure RetrieveCustVendName()
    var
        Vendor: Record Vendor;
        Customer: Record Customer;
    begin
        Rec."Vendor/Customer Name" := '';

        case Rec."Vendor/Customer" of
            Rec."Vendor/Customer"::Vendor:
                if Vendor.Get(Rec."Vendor/Customer No.") then
                    Rec."Vendor/Customer Name" := Vendor.Name;
            Rec."Vendor/Customer"::Customer:
                if Customer.Get(Rec."Vendor/Customer No.") then
                    Rec."Vendor/Customer Name" := Customer.Name;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateWhseReceipt(var ReceiptBook_PT: Record "BET FN Receipt Book"; var IsHandled: Boolean)
    begin
    end;
}

