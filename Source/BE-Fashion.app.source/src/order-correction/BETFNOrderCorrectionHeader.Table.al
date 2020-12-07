/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079261 "BET FN Order Correction Header"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen
    // BEDAV SF 22.02.16 new field 50
    // BEDAV SF 04.03.16 Debitorfilter von FlowFilter auf normales Feld,Debitorfilter Text 100 u. kein ValidateTable Relation,
    //                   Shipment Date Filter von FlowFilter auf normales Feld
    // beterna CLI 11.03.19 Code-Isolierung: Variable in Trigger "Shipment Date Filter - OnValidate" angepasst (COD41 -> COD5079428)
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 5 No. Series

    Caption = 'Order Correction Header';
    DrillDownPageID = "BET FN Order Correction List";
    LookupPageID = "BET FN Order Correction List";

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
                    NoSeriesMngmt_GC.TestManual(FashionSetup_GT."Sales Order Corrections");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Processing Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Processing Date';
        }
        field(4; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(5; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(6; "Description 2"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(7; "Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
        }
        field(8; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
        }
        field(9; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(10; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            InitValue = Cancel;
            OptionCaption = 'Substitute,Cancel,New Shipment Date,,,,,Order Text';
            OptionMembers = Substitute,Cancel,"New Shipment Date",,,,,"Order Text";

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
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
                end;

                if Type <> xRec.Type then begin
                    FashionSetup_LT.Get();
                    FashionSetup_LT.TestField("Sales Preorder Order Type");

                    if (Type = Type::"New Shipment Date") and ("Order Type (variable)" <> FashionSetup_LT."Sales Preorder Order Type") then
                        if not Confirm(ModifySalesLineWithoutAvailabilityCheckQst) then
                            CorrectionDoc_GT.TestField("Order Type (variable)", FashionSetup_LT."Sales Preorder Order Type");
                end;
            end;
        }
        field(11; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(12; "From Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Order No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));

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
            DataClassification = CustomerContent;
            Caption = 'To Order No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));

            trigger OnValidate()
            begin
                if ("From Order No." <> '') and (("To Order No." = '') or ("To Order No." < "From Order No.")) then
                    "To Order No." := "From Order No.";
            end;
        }
        field(15; "Customer Filter"; Code[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Filter';
            TableRelation = Customer;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(16; "Shipment Date Filter"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Filter';

            trigger OnValidate()
            var
                TextManagement_LC: Codeunit "BET FN Text Mgt Functions";
            begin
                // BEDAV SF 04.03.16...
                // ApplicationManagement_LC.MakeDateFilter("Shipment Date Filter");
                TextManagement_LC.CreateDateFilter_FN("Shipment Date Filter");  // beterna CLI 11.03.19
                // ...BEDAV bf SF 04.03.16
            end;
        }
        field(19; "New Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'New Shipment Date';

            trigger OnValidate()
            begin
                if "New Shipment Date" <> 0D then
                    TestField(Type, Type::"New Shipment Date");
                UpdateLines(Rec, FieldNo("New Shipment Date"));
            end;
        }
        field(40; "Location Filter"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Filter';
        }
        field(41; "Agent Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent Filter';
            TableRelation = "BET FN Agent";
        }
        field(45; "Process Sales Orders"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Sales Orders';
        }
        field(46; "Posted Corr. Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Corr. Document No.';
        }
        field(47; "Cancel Reason Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Cancel Reason".Description WHERE(Code = FIELD("Cancel Reason Code")));
            Caption = 'Cancel Reason Description';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Cancel Reason";
        }
        field(60; "By Substitute Save Price/Disc"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'By Substitute Save Price/Disc';
            Description = 'BEDAV SF 22.02.16';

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
            NoSeriesMngmt_GC.InitSeries(FashionSetup_GT."Sales Order Corrections", xRec."No. Series", 0D, "No.", "No. Series");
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
        NoSeriesMngmt_GC: Codeunit NoSeriesManagement;

    [Scope('OnPrem')]
    procedure AssistEdit(OldCorrectionDoc_PT: Record "BET FN Order Correction Header"): Boolean
    begin
        CorrectionDoc_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Sales Order Corrections");
        if NoSeriesMngmt_GC.SelectSeries(FashionSetup_GT."Sales Order Corrections", OldCorrectionDoc_PT."No. Series",
           CorrectionDoc_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Sales Order Corrections");
            NoSeriesMngmt_GC.SetSeries(CorrectionDoc_GT."No.");
            Rec := CorrectionDoc_GT;
            exit(true);
        end;

    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure UpdateLines(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; FieldNo_P: Integer)
    var
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
    begin
        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionHeader_PT."No.");
        if OrderCorrectionLine_LT.FindSet(true, false) then
            repeat
                case FieldNo_P of
                    OrderCorrectionHeader_PT.FieldNo("New Shipment Date"):
                        OrderCorrectionLine_LT.Validate("New Shipment Date", OrderCorrectionHeader_PT."New Shipment Date");

                end;
                OrderCorrectionLine_LT.Modify();
            until OrderCorrectionLine_LT.Next() = 0;
    end;
}

