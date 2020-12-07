/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
table 5232710 "BET FN Order Proposal Header"
{
    // beterna MTH 25.07.18 KBS
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 12 No. Series

    Caption = 'Order Proposal Header';
    DrillDownPageID = "BET FN Order Proposal List";
    LookupPageID = "BET FN Order Proposal List";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgt_GC.TestManual(FashionSetup_GT."Order Proposal Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(8; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'New,Open,Ordered';
            OptionMembers = New,Open,Ordered;
        }
        field(12; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(13; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Editable = false;
        }
        field(14; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
            Editable = false;
        }
        field(15; "User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'User ID';
            Editable = false;
            TableRelation = User;
        }
        field(20; "Type of Calculation"; Option)
        {

            Caption = 'Type of Calculation';
            DataClassification = CustomerContent;
            Description = 'KBS beterna MTH 17.08.18';
            OptionCaption = 'Model,Component,Model and Component';
            OptionMembers = Model,Component,"Model and Component";

            trigger OnValidate()
            begin
                NoLines(FieldCaption("Type of Calculation"));
            end;
        }
        field(100; "Sales Orders until Ship.-Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Orders until Shipment Date';

            trigger OnValidate()
            begin
                NoLines(FieldCaption("Sales Orders until Ship.-Date"));
            end;
        }
        field(101; "Purch.-Orders until Rcpt.-Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Orders until Whse. Rec. Date';

            trigger OnValidate()
            begin
                NoLines(FieldCaption("Purch.-Orders until Rcpt.-Date"));
                Validate("Purch.-Comp. until Provi.-Date", "Purch.-Orders until Rcpt.-Date");   // beterna MTH 25.07.18
            end;
        }
        field(102; "Purch.-Comp. until Provi.-Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Component until Providing Date';
            Description = 'KBS beterna MTH 25.07.18';

            trigger OnValidate()
            begin
                NoLines(FieldCaption("Purch.-Comp. until Provi.-Date"));
            end;
        }
        field(110; "Order Season Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Filter';
            TableRelation = "BET FN Season".Code;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                Season_LT: Record "BET FN Season";
            begin
                NoLines(FieldCaption("Order Season Filter"));
                if "Order Season Filter" <> '' then begin
                    Season_LT.SetFilter(Code, "Order Season Filter");
                    "Order Season Filter" := Season_LT.GetFilter(Code);
                end;
            end;
        }
        field(111; "Item No. 2 Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2 Filter';
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;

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
                    "Item No. 2 Filter" := Item_LT.GetFilter("No. 2");
                end;
            end;
        }
        field(112; "Item No. Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. Filter';
            TableRelation = Item."No.";
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                NoLines(FieldCaption("Item No. Filter"));
                if "Item No. Filter" <> '' then begin
                    Item_LT.SetFilter("No.", "Item No. Filter");
                    "Item No. Filter" := Item_LT.GetFilter("No.");
                end;
            end;
        }
        field(113; "Item Category Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Filter';
            TableRelation = "Item Category";
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                NoLines(FieldCaption("Item Category Filter"));
            end;
        }
        field(114; "Location Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Filter';
            TableRelation = Location;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                Location_LT: Record Location;
            begin
                NoLines(FieldCaption("Location Filter"));
                if "Location Group Filter" <> '' then begin
                    "Location Group Filter" := '';
                    Location_LT.SetFilter(Code, "Location Filter");
                    "Location Filter" := Location_LT.GetFilter(Code);
                end;
            end;
        }
        field(115; "Location Group Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Group Filter';
            TableRelation = "BET FN Location Group";
            ValidateTableRelation = false;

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
                                    "Location Filter" := "Location Filter" + '|';
                                "Location Filter" := "Location Filter" + LocationAssigned_LT."Location Code";
                            end;
                        until LocationAssigned_LT.Next() = 0;
                end;
            end;
        }
        field(116; "Vendor Filter"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Filter';
            TableRelation = Vendor;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                NoLines(FieldCaption("Vendor Filter"));
            end;
        }
        field(118; "Replenishment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment Date';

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
            CalcFormula = Sum("BET FN Order Proposal Line"."Replenishment Qty." WHERE("Order Proposal No." = FIELD("No."),
                                                                                Sum = CONST(false)));
            Caption = 'Replenishment Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(300; "Build Sum Lines"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Build Sum Lines';
            InitValue = true;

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

    fieldgroups
    {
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
            NoSeriesMgt_GC.InitSeries(FashionSetup_GT."Order Proposal Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
        "Creation Date" := WorkDate();
        "Creation Time" := Time();
        "User ID" := UserId();
    end;

    trigger OnModify()
    begin
        if Status = Status::Ordered then
            TestField(Status, Status::Open);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    [Scope('OnPrem')]
    procedure AssistEdit(OldOrderProposalHeader_PT: Record "BET FN Order Proposal Header"): Boolean
    var
        OrderProposalHeader_LT: Record "BET FN Order Proposal Header";
    begin
        OrderProposalHeader_LT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Order Proposal Nos.");
        if NoSeriesMgt_GC.SelectSeries(FashionSetup_GT."Order Proposal Nos.", OldOrderProposalHeader_PT."No. Series", OrderProposalHeader_LT."No. Series") then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Order Proposal Nos.");
            NoSeriesMgt_GC.SetSeries(OrderProposalHeader_LT."No.");
            Rec := OrderProposalHeader_LT;
            exit(true);
        end;

    end;

    [Scope('OnPrem')]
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

