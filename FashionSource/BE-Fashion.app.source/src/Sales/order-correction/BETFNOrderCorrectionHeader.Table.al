/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079261 "BET FN Order Correction Header"
{
    Caption = 'Order Correction Header';
    DrillDownPageId = "BET FN Order Correction List";
    LookupPageId = "BET FN Order Correction List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Order Correction Header" = r,
                      tabledata "BET FN Order Correction Line" = rmd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT."Sales Order Corrections");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Processing Date"; Date)
        {
            Caption = 'Processing Date';
            ToolTip = 'Specifies the Processing Date.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(5; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(6; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
        }
        field(7; "Cancel Reason Code"; Code[10])
        {
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the Cancel Reason Code.';
        }
        field(8; "Order Season"; Code[10])
        {
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Order Season.';
        }
        field(9; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            ToolTip = 'Specifies the Status.';
        }
        field(10; Type; Enum "BET FN Order Correction Type")
        {
            Caption = 'Type';
            InitValue = Cancel;
            ToolTip = 'Specifies the Type.';
            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                ConfirmManagement: Codeunit "Confirm Management";
                BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                ModifySalesLineWithoutAvailabilityCheckQst: Label 'Sales Lines will be modified without checking the availabilty.\Continue...';
            begin
                CheckLinesExists(Rec, true);

                case Type of
                    Type::"New Shipment Date":
                        "New Shipment Date" := 0D;
                    Type::Cancel:
                        "New Shipment Date" := 0D;
                    Type::"Order Text",
                    Type::Substitute:
                        begin
                            "New Shipment Date" := 0D;
                            "Cancel Reason Code" := '';
                        end;
                    else
#pragma warning disable AL0432
                        OnElseCheckType(Rec, CurrFieldNo);
#pragma warning restore AL0432
                        OnElseCheckType2(Rec, CurrFieldNo);
                end;
#pragma warning disable AL0432
                OnAfterCheckType(Rec, CurrFieldNo);
#pragma warning restore AL0432
                OnAfterCheckType2(Rec, CurrFieldNo);
                if Type <> xRec.Type then begin
                    FashionSetup_LT.Get();
                    if FashionSetup_LT."Sales Preorder Order Type" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Sales Preorder Order Type"));

                    if (Type = Type::"New Shipment Date") and ("Order Type (variable)" <> FashionSetup_LT."Sales Preorder Order Type") then
                        if not ConfirmManagement.GetResponse(ModifySalesLineWithoutAvailabilityCheckQst, false) then
                            CorrectionDoc_GT.TestField("Order Type (variable)", FashionSetup_LT."Sales Preorder Order Type");
                end;
            end;
        }
        field(11; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Order Type (variable).';
        }
        field(12; "From Order No."; Code[20])
        {
            Caption = 'From Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the From Order No.';
            trigger OnValidate()
            begin
                if ("From Order No." <> '') and ("To Order No." = '') then
                    "To Order No." := "From Order No.";

                if ("From Order No." = '') and ("To Order No." <> '') then
                    "From Order No." := "To Order No.";
            end;
        }
        field(13; "To Order No."; Code[20])
        {
            Caption = 'To Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the To Order No.';
            trigger OnValidate()
            begin
                if ("From Order No." <> '') and (("To Order No." = '') or ("To Order No." < "From Order No.")) then
                    "To Order No." := "From Order No.";
            end;
        }
        field(15; "Customer Filter"; Code[100])
        {
            Caption = 'Customer Filter';
            TableRelation = Customer;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Customer Filter.';
        }
        field(16; "Shipment Date Filter"; Text[30])
        {
            Caption = 'Shipment Date Filter';
            ToolTip = 'Specifies the Shipment Date Filter.';
            trigger OnValidate()
            var
                TextManagement_LC: Codeunit "BET FN Text Mgt Functions";
            begin
#pragma warning disable AA0139
                TextManagement_LC.CreateDateFilter_FN("Shipment Date Filter");
#pragma warning restore AA0139
            end;
        }
        field(19; "New Shipment Date"; Date)
        {
            Caption = 'New Shipment Date';
            ToolTip = 'Specifies the New Shipment Date.';
            trigger OnValidate()
            begin
                if "New Shipment Date" <> 0D then
                    TestField(Type, Type::"New Shipment Date");
                UpdateLines(Rec, FieldNo("New Shipment Date"));
            end;
        }
        field(40; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            ToolTip = 'Specifies the Location Filter.';
        }
        field(41; "Agent Filter"; Text[250])
        {
            Caption = 'Agent Filter';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent Filter.';
        }
        field(45; "Process Sales Orders"; Boolean)
        {
            Caption = 'Process Sales Orders';
            ToolTip = 'Specifies the Process Sales Orders.';
        }
        field(46; "Posted Corr. Document No."; Code[20])
        {
            Caption = 'Posted Corr. Document No.';
        }
        field(47; "Cancel Reason Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Cancel Reason".Description where(Code = field("Cancel Reason Code")));
            Caption = 'Cancel Reason Description';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the Cancel Reason Description.';
        }
        field(60; "By Substitute Save Price/Disc"; Boolean)
        {
            Caption = 'By Substitute Save Price/Disc';
            ToolTip = 'Specifies the By Substitute Save Price/Disc.';
            trigger OnValidate()
            begin
                TestField(Type, Type::Substitute);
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

    trigger OnDelete()
    var
        CorrectionDocLine_LT: Record "BET FN Order Correction Line";
    begin
        CorrectionDocLine_LT.SetRange("Document No.", "No.");
        CorrectionDocLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Sales Order Corrections");
            if NoSeries.AreRelated(FashionSetup_GT."Sales Order Corrections", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Sales Order Corrections";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
        "Processing Date" := WorkDate();

        "Process Sales Orders" := true;
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        CorrectionDoc_GT: Record "BET FN Order Correction Header";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(OldCorrectionDoc_PT: Record "BET FN Order Correction Header"): Boolean
    begin
        CorrectionDoc_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Sales Order Corrections");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Sales Order Corrections", OldCorrectionDoc_PT."No. Series",
           CorrectionDoc_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Sales Order Corrections");
            Rec := CorrectionDoc_GT;
            Rec."No." := NoSeries.GetNextNo(CorrectionDoc_GT."No. Series");
            exit(true);
        end;

    end;

    procedure CheckLinesExists(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; ShowError_P: Boolean)
    var
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
        ChangeNotAllowedErr: Label 'Lines existing. Change not allowed.';
    begin
        OrderCorrectionHeader_PT.TestField(Status, OrderCorrectionHeader_PT.Status::Open);

        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionHeader_PT."No.");
        if not OrderCorrectionLine_LT.IsEmpty() then
            if ShowError_P then
                Error(ChangeNotAllowedErr)
            else
                Message(ChangeNotAllowedErr);
    end;

    procedure UpdateLines(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; FieldNo_P: Integer)
    var
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
    begin
        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionHeader_PT."No.");
        if OrderCorrectionLine_LT.FindSet(true) then
            repeat
                case FieldNo_P of
                    OrderCorrectionHeader_PT.FieldNo("New Shipment Date"):
                        OrderCorrectionLine_LT.Validate("New Shipment Date", OrderCorrectionHeader_PT."New Shipment Date");
                    else
                        OnElseUpdateLines(OrderCorrectionHeader_PT, OrderCorrectionLine_LT, FieldNo_P);
                end;
                OrderCorrectionLine_LT.Modify();
            until OrderCorrectionLine_LT.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnAfterCheckType2 instead', '26.3')]
    local procedure OnAfterCheckType(BETFNOrderCorrectionHeader: Record "BET FN Order Correction Header"; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('Use OnElseCheckType2 instead', '26.3')]
    local procedure OnElseCheckType(BETFNOrderCorrectionHeader: Record "BET FN Order Correction Header"; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseUpdateLines(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; FieldNo_P: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseCheckType2(var BETFNOrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckType2(var BETFNOrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; CurrFieldNo: Integer)
    begin
    end;
}

