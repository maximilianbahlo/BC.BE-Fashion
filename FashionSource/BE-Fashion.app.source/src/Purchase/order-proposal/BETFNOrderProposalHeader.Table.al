/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
table 5232710 "BET FN Order Proposal Header"
{
    Caption = 'Order Proposal Header';
    DrillDownPageId = "BET FN Order Proposal List";
    LookupPageId = "BET FN Order Proposal List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Location Assigned" = r,
                      tabledata "BET FN Order Proposal Header" = r,
                      tabledata "BET FN Order Proposal Line" = rd,
                      tabledata "BET FN Season" = r,
                      tabledata "Item" = r,
                      tabledata "Location" = r;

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
                    NoSeries.TestManual(FashionSetup_GT."Order Proposal Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(8; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'New,Open,Ordered';
            OptionMembers = New,Open,Ordered;
            ToolTip = 'Specifies the Status.';
        }
        field(12; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the No. Series.';
        }
        field(13; "Creation Date"; Date)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Creation Date';
            Editable = false;
            ToolTip = 'Specifies the Creation Date.';
        }
        field(14; "Creation Time"; Time)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Creation Time';
            Editable = false;
            ToolTip = 'Specifies the Creation Time.';
        }
        field(15; "User ID"; Code[50])
        {
            Caption = 'User ID';
            Editable = false;
            TableRelation = User;
            ToolTip = 'Specifies the User ID.';
        }
        field(20; "Type of Calculation"; Option)
        {

            Caption = 'Type of Calculation';
            OptionCaption = 'Model,Component,Model and Component';
            OptionMembers = Model,Component,"Model and Component";
            ToolTip = 'Specifies the Type of Calculation.';
            trigger OnValidate()
            begin
                NoLines(FieldCaption("Type of Calculation"));
            end;
        }
        field(100; "Sales Orders until Ship.-Date"; Date)
        {
            Caption = 'Orders until Shipment Date';
            ToolTip = 'Specifies the Sales Orders until Ship.-Date.';
            trigger OnValidate()
            begin
                NoLines(FieldCaption("Sales Orders until Ship.-Date"));
            end;
        }
        field(101; "Purch.-Orders until Rcpt.-Date"; Date)
        {
            Caption = 'Purch. Orders until Whse. Rec. Date';
            ToolTip = 'Specifies the Purch.-Orders until Rcpt.-Date.';
            trigger OnValidate()
            begin
                NoLines(FieldCaption("Purch.-Orders until Rcpt.-Date"));
                Validate("Purch.-Comp. until Provi.-Date", "Purch.-Orders until Rcpt.-Date");
            end;
        }
        field(102; "Purch.-Comp. until Provi.-Date"; Date)
        {
            Caption = 'Purch. Component until Providing Date';
            ToolTip = 'Specifies the Purch.-Comp. until Provi.-Date.';
            trigger OnValidate()
            begin
                NoLines(FieldCaption("Purch.-Comp. until Provi.-Date"));
            end;
        }
        field(110; "Order Season Filter"; Text[50])
        {
            Caption = 'Order Season Filter';
            TableRelation = "BET FN Season".Code;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Order Season Filter.';
            trigger OnValidate()
            var
                Season_LT: Record "BET FN Season";
            begin
                NoLines(FieldCaption("Order Season Filter"));
                if "Order Season Filter" <> '' then begin
                    Season_LT.SetFilter(Code, "Order Season Filter");
                    "Order Season Filter" := CopyStr(Season_LT.GetFilter(Code), 1, 50);
                end;
            end;
        }
        field(111; "Item No. 2 Filter"; Text[50])
        {
            Caption = 'Item No. 2 Filter';
            ToolTip = 'Specifies the Item No. 2 Filter.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2 Filter", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                NoLines(FieldCaption("Item No. 2 Filter"));
                if "Item No. 2 Filter" <> '' then begin
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetFilter("No. 2", "Item No. 2 Filter");
                    "Item No. 2 Filter" := CopyStr(Item_LT.GetFilter("No. 2"), 1, 50);
                end;
            end;
        }
        field(112; "Item No. Filter"; Text[50])
        {
            Caption = 'Item No. Filter';
            TableRelation = Item."No.";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Item No. Filter.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                NoLines(FieldCaption("Item No. Filter"));
                if "Item No. Filter" <> '' then begin
                    Item_LT.SetFilter("No.", "Item No. Filter");
                    "Item No. Filter" := CopyStr(Item_LT.GetFilter("No."), 1, 50);
                end;
            end;
        }
        field(113; "Item Category Filter"; Text[50])
        {
            Caption = 'Item Category Filter';
            TableRelation = "Item Category";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Item Category Filter.';
            trigger OnValidate()
            begin
                NoLines(FieldCaption("Item Category Filter"));
            end;
        }
        field(114; "Location Filter"; Text[50])
        {
            Caption = 'Location Filter';
            TableRelation = Location;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Location Filter.';
            trigger OnValidate()
            var
                Location_LT: Record Location;
            begin
                NoLines(FieldCaption("Location Filter"));
                if "Location Group Filter" <> '' then begin
                    "Location Group Filter" := '';
                    Location_LT.SetFilter(Code, "Location Filter");
                    "Location Filter" := CopyStr(Location_LT.GetFilter(Code), 1, 50);
                end;
            end;
        }
        field(115; "Location Group Filter"; Text[50])
        {
            Caption = 'Location Group Filter';
            TableRelation = "BET FN Location Group";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Location Group Filter.';
            trigger OnValidate()
            var
                LocationAssigned_LT: Record "BET FN Location Assigned";
            begin
                NoLines(FieldCaption("Location Group Filter"));
                if "Location Group Filter" <> '' then begin
                    "Location Filter" := '';
                    LocationAssigned_LT.SetFilter("Location Group Code", "Location Group Filter");
                    if LocationAssigned_LT.FindSet() then
                        repeat
                            if LocationAssigned_LT."Location Code" <> '' then begin
                                if "Location Filter" <> '' then
                                    "Location Filter" := CopyStr("Location Filter" + '|', 1, 50);
                                "Location Filter" := CopyStr("Location Filter" + LocationAssigned_LT."Location Code", 1, 50);
                            end;
                        until LocationAssigned_LT.Next() = 0;
                end;
            end;
        }
        field(116; "Vendor Filter"; Text[50])
        {
            Caption = 'Vendor Filter';
            TableRelation = Vendor;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Vendor Filter.';
            trigger OnValidate()
            begin
                NoLines(FieldCaption("Vendor Filter"));
            end;
        }
        field(118; "Replenishment Date"; Date)
        {
            Caption = 'Replenishment Date';
            ToolTip = 'Specifies the Replenishment Date.';
            trigger OnValidate()
            var
                YouCannotChangeFieldErr: Label 'You can not change field %1 in order proposal %2, because the status is %3.', Comment = '%1, %2, %3';
            begin
                if Status = Status::Ordered then
                    Error(YouCannotChangeFieldErr, FieldCaption("Replenishment Date"), "No.", Status);
            end;
        }
        field(200; "Replenishment Qty."; Decimal)
        {

            BlankZero = true;
            CalcFormula = sum("BET FN Order Proposal Line"."Replenishment Qty." where("Order Proposal No." = field("No."),
                                                                                Sum = const(false)));
            Caption = 'Replenishment Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Replenishment Qty.';
        }
        field(300; "Build Sum Lines"; Boolean)
        {
            Caption = 'Build Sum Lines';
            InitValue = true;
            ToolTip = 'Specifies the Build Sum Lines.';
            trigger OnValidate()
            begin
                NoLines(FieldCaption("Build Sum Lines"));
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

    trigger OnDelete()
    var
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
    begin
        OrderProposalLine_LT.SetRange("Order Proposal No.", "No.");
        OrderProposalLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField("Order Proposal Nos.");
            if NoSeries.AreRelated(FashionSetup_GT."Order Proposal Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Order Proposal Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
#pragma warning disable AL0432
        "Creation Date" := WorkDate();
        "Creation Time" := Time();
#pragma warning restore AL0432
        "User ID" := BETFNHelpersGeneral.ReturnUserId();
    end;

    trigger OnModify()
    begin
        if Status = Status::Ordered then
            TestField(Status, Status::Open);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    procedure AssistEdit(OldOrderProposalHeader_PT: Record "BET FN Order Proposal Header"): Boolean
    var
        OrderProposalHeader_LT: Record "BET FN Order Proposal Header";
    begin
        OrderProposalHeader_LT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Order Proposal Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Order Proposal Nos.", OldOrderProposalHeader_PT."No. Series", OrderProposalHeader_LT."No. Series") then begin
            Rec := OrderProposalHeader_LT;
            Rec."No." := NoSeries.GetNextNo(OrderProposalHeader_LT."No. Series");
            exit(true);
        end;

    end;

    procedure NoLines(FiedlCaption_P: Text)
    var
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
        YouCannotChangeFieldInOrderProposalErr: Label 'You can not change field %1  in order proposal %2, because rows are already exists.', Comment = '%1, %2';
    begin
        case Status of
            Status::New:
                exit;
            Status::Open:
                begin
                    OrderProposalLine_LT.SetRange("Order Proposal No.", "No.");
                    if not OrderProposalLine_LT.IsEmpty() then
                        Error(YouCannotChangeFieldInOrderProposalErr, FiedlCaption_P, "No.");
                end;
            Status::Ordered:
                TestField(Status, Status::New);
        end;
    end;
}

