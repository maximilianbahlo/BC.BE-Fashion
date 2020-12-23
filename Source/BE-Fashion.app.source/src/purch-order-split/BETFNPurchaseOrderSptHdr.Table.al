/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
table 5407650 "BET FN Purchase Order Spt Hdr"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'Purchase Order Split Header';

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
                    FashionSetup_GT.TestField("Delivery Distribution Nos.");
                    NoSeriesManagement_GC.TestManual(FashionSetup_GT."Delivery Distribution Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(4; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(5; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';

            trigger OnValidate()
            begin
                UpdatePurchaseOrderSplitLines(Rec, FieldNo("Expected Receipt Date"));
            end;
        }
        field(6; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(7; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';

            trigger OnValidate()
            begin
                UpdatePurchaseOrderSplitLines(Rec, FieldNo(Finished));
            end;
        }
        field(8; "Destination Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Document No.';

            trigger OnValidate()
            begin
                UpdatePurchaseOrderSplitLines(Rec, FieldNo("Destination Document No."));
            end;
        }
        field(9; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";

            trigger OnValidate()
            begin
                TestField(Finished, false);
                if xRec."Shipping Agent Code" <> "Shipping Agent Code" then
                    Validate("Shipping Agent Service Code", '');
            end;
        }
        field(10; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));

            trigger OnLookup()
            begin
                TestField(Finished, false);
                TestField("Shipping Agent Code");
                ValidateShippingAgentServiceMethod(Rec);
                Validate("Lead Time Calculation");
            end;

            trigger OnValidate()
            begin
                TestField(Finished, false);
                if "Shipping Agent Service Code" = '' then begin
                    Clear("Lead Time Calculation");
                    Validate("Shipping Country/Region Code", '');
                    Validate("Exit Point", '');
                end else
                    ValidateShippingAgentServiceMethod(Rec);

                Validate("Lead Time Calculation");
            end;
        }
        field(11; "Shipping Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(13; "Exit Point"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Exit Point';
            TableRelation = "Entry/Exit Point";
        }
        field(16; "Lead Time Calculation"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Lead Time Calculation';

            trigger OnValidate()
            begin
                TestField(Finished, false);
                UpdatePurchaseOrderSplitLines(Rec, FieldNo("Lead Time Calculation"));

                if Format("Lead Time Calculation") <> '' then begin
                    TestField("Shipment Date Ex Work");
                    CalcLeadTime(FieldNo("Lead Time Calculation"));
                end;
            end;
        }
        field(17; "Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';

            trigger OnValidate()
            begin
                TestField(Finished, false);
                UpdatePurchaseOrderSplitLines(Rec, FieldNo("Shipment Date Ex Work"));

                if "Shipment Date Ex Work" <> 0D then
                    CalcLeadTime(FieldNo("Shipment Date Ex Work"));
            end;
        }
        field(18; "Shipment Method Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Method Code';
            TableRelation = "Shipment Method";

            trigger OnValidate()
            begin
                TestField(Finished, false);
            end;
        }
        field(19; "Shipping Agent Service Desc."; Text[100])
        {

            CalcFormula = Lookup("Shipping Agent Services".Description WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"),
                                                                              Code = FIELD("Shipping Agent Service Code"),
                                                                              "BET FN Country Region Code" = FIELD("Shipping Country/Region Code"),
                                                                              "BET FN Exit Point Code" = FIELD("Exit Point")));
            Caption = 'Shipping Agent Service Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = Lookup("Shipping Agent".Name WHERE(Code = FIELD("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; Comment; Boolean)
        {

            // CalcFormula = Exist ("Comment Line" WHERE("Table Name" = CONST(17),
            //                                           "No." = FIELD("No.")));
            DataClassification = CustomerContent;
            Caption = 'Comment';
            Editable = false;
            // FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Source Document No.", Finished)
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Destination Document No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
    begin
        //TESTFIELD(Finished,FALSE);  //Zum Testen raus TJ

        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", "No.");
        if not PurchaseOrderSplitLine_LT.IsEmpty() then
            PurchaseOrderSplitLine_LT.DeleteAll();

        PurchaseOrderSplitEntry_LT.Reset();
        PurchaseOrderSplitEntry_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        PurchaseOrderSplitEntry_LT.SetRange("Document No.", "No.");
        if not PurchaseOrderSplitEntry_LT.IsEmpty() then
            PurchaseOrderSplitEntry_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField("Delivery Distribution Nos.");
            NoSeriesManagement_GC.InitSeries(FashionSetup_GT."Delivery Distribution Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    trigger OnModify()
    begin
        TestField(Finished, false);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesManagement_GC: Codeunit NoSeriesManagement;

    [Scope('OnPrem')]
    procedure AssistEdit(OldPurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"): Boolean
    var
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
    begin
        PurchaseOrderSplitHeader_LT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Delivery Distribution Nos.");
        if NoSeriesManagement_GC.SelectSeries(FashionSetup_GT."Delivery Distribution Nos.", OldPurchaseOrderSplitHeader_PT."No. Series", PurchaseOrderSplitHeader_LT."No. Series") then begin
            NoSeriesManagement_GC.SetSeries(PurchaseOrderSplitHeader_LT."No.");
            Rec := PurchaseOrderSplitHeader_LT;
            exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure ValidateShippingAgentServiceMethod(var PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr")
    var
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        NoShippingAgentServiceFoundErr: Label 'No Shipping Agent Servive from Shipping Agent %1 to Country %2 found. ', Comment = '%1, %2';
    begin
        if PurchaseOrderSplitHeader_PT."Shipping Agent Code" <> '' then begin
            ShippingAgentServices_LT.Reset();
            ShippingAgentServices_LT.SetRange("Shipping Agent Code", PurchaseOrderSplitHeader_PT."Shipping Agent Code");
            if ShippingAgentServices_LT.IsEmpty() then
                Error(NoShippingAgentServiceFoundErr, PurchaseOrderSplitHeader_PT."Shipping Agent Code", PurchaseOrderSplitHeader_PT."Shipping Country/Region Code");

            if Page.RunModal(0, ShippingAgentServices_LT, ShippingAgentServices_LT."Shipping Agent Code") <> Action::LookupOK then
                exit;

            PurchaseOrderSplitHeader_PT."Shipping Agent Code" := ShippingAgentServices_LT."Shipping Agent Code";
            PurchaseOrderSplitHeader_PT."Shipping Agent Service Code" := ShippingAgentServices_LT.Code;
            PurchaseOrderSplitHeader_PT."Lead Time Calculation" := ShippingAgentServices_LT."Shipping Time";
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcLeadTime(FieldNo_P: Integer)
    begin
        case FieldNo_P of
            FieldNo("Expected Receipt Date"):
                if Format("Lead Time Calculation") <> '' then
                    Validate("Shipment Date Ex Work", CalcDate('-' + Format("Lead Time Calculation"), "Expected Receipt Date"))
                else
                    Validate("Shipment Date Ex Work", "Expected Receipt Date");
            FieldNo("Lead Time Calculation"):
                Validate("Expected Receipt Date", CalcDate("Lead Time Calculation", "Shipment Date Ex Work"));
            FieldNo("Shipment Date Ex Work"):
                if Format("Lead Time Calculation") <> '' then
                    Validate("Expected Receipt Date", CalcDate("Lead Time Calculation", "Shipment Date Ex Work"))
                else
                    Validate("Expected Receipt Date", "Shipment Date Ex Work");

        end;
    end;

    [Scope('OnPrem')]
    procedure UpdatePurchaseOrderSplitLines(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"; FieldNo_P: Integer)
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
    begin
        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        if PurchaseOrderSplitLine_LT.FindSet(true, false) then
            repeat
                case FieldNo_P of
                    PurchaseOrderSplitHeader_PT.FieldNo("Expected Receipt Date"):
                        PurchaseOrderSplitLine_LT.Validate("Expected Receipt Date", PurchaseOrderSplitHeader_PT."Expected Receipt Date");
                    PurchaseOrderSplitHeader_PT.FieldNo("Shipment Date Ex Work"):
                        PurchaseOrderSplitLine_LT.Validate("Planned Shipment Date", PurchaseOrderSplitHeader_PT."Shipment Date Ex Work");
                    PurchaseOrderSplitHeader_PT.FieldNo("Lead Time Calculation"):
                        PurchaseOrderSplitLine_LT.Validate("Lead Time Calculation", PurchaseOrderSplitHeader_PT."Lead Time Calculation");
                    PurchaseOrderSplitHeader_PT.FieldNo(Finished):
                        PurchaseOrderSplitLine_LT.Validate(Finished, PurchaseOrderSplitHeader_PT.Finished);
                    PurchaseOrderSplitHeader_PT.FieldNo("Destination Document No."):
                        PurchaseOrderSplitLine_LT.Validate("Destination Document No.", PurchaseOrderSplitHeader_PT."Destination Document No.");
                end;
                PurchaseOrderSplitLine_LT.Modify();
            until PurchaseOrderSplitLine_LT.Next() = 0;
    end;
}

