/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
table 5407650 "BET FN Purchase Order Spt Hdr"
{

    Caption = 'Purchase Order Split Header';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Purchase Order Split Lt";
    DrillDownPageId = "BET FN Purchase Order Split Lt";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Purchase Order Split Ln" = rmd,
        tabledata "BET FN Purchase Order Spt Ent" = rd,
        tabledata "Shipping Agent Services" = r;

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
                    FashionSetup_GT.TestField("Delivery Distribution Nos.");
                    NoSeries.TestManual(FashionSetup_GT."Delivery Distribution Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(5; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the Expected Receipt Date.';
            trigger OnValidate()
            begin
                UpdatePurchaseOrderSplitLines(Rec, FieldNo("Expected Receipt Date"));

                if ("Expected Receipt Date" <> 0D) and (CurrFieldNo = FieldNo("Expected Receipt Date")) then
                    CalcLeadTime(FieldNo("Expected Receipt Date"));
            end;
        }
        field(6; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            ToolTip = 'Specifies the Source Document No.';
        }
        field(7; Finished; Boolean)
        {
            Caption = 'Finished';
            ToolTip = 'Specifies if a new split purchase order has been created.';
            trigger OnValidate()
            begin
                UpdatePurchaseOrderSplitLines(Rec, FieldNo(Finished));
            end;
        }
        field(8; "Destination Document No."; Code[20])
        {
            Caption = 'Destination Document No.';
            ToolTip = 'Specifies the Destination Document No.';
            trigger OnValidate()
            begin
                UpdatePurchaseOrderSplitLines(Rec, FieldNo("Destination Document No."));
            end;
        }
        field(9; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code.';
            trigger OnValidate()
            begin
                TestField(Finished, false);
                if xRec."Shipping Agent Code" <> "Shipping Agent Code" then
                    Validate("Shipping Agent Service Code", '');
            end;
        }
        field(10; "Shipping Agent Service Code"; Code[10])
        {
            Caption = 'Shipping Agent Service Code';
            TableRelation = "Shipping Agent Services".Code where("Shipping Agent Code" = field("Shipping Agent Code"));
            ToolTip = 'Specifies the Shipping Agent Service Code.';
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
            Caption = 'Shipping Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Shipping Country/Region Code.';
        }
        field(13; "Exit Point"; Code[10])
        {
            Caption = 'Exit Point';
            TableRelation = "Entry/Exit Point";
            ToolTip = 'Specifies the Exit Point.';
        }
        field(16; "Lead Time Calculation"; DateFormula)
        {
            Caption = 'Lead Time Calculation';
            ToolTip = 'Specifies the Lead Time Calculation.';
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
            Caption = 'Shipment Date Ex Work';
            ToolTip = 'Specifies the Shipment Date Ex Work.';
            trigger OnValidate()
            begin
                TestField(Finished, false);
                UpdatePurchaseOrderSplitLines(Rec, FieldNo("Shipment Date Ex Work"));

                if ("Shipment Date Ex Work" <> 0D) and (CurrFieldNo = FieldNo("Shipment Date Ex Work")) then
                    CalcLeadTime(FieldNo("Shipment Date Ex Work"));
            end;
        }
        field(18; "Shipment Method Code"; Code[10])
        {
            Caption = 'Shipment Method Code';
            TableRelation = "Shipment Method";
            ToolTip = 'Specifies the Shipment Method Code.';
            trigger OnValidate()
            begin
                TestField(Finished, false);
            end;
        }
        field(19; "Shipping Agent Service Desc."; Text[100])
        {

            CalcFormula = lookup("Shipping Agent Services".Description where("Shipping Agent Code" = field("Shipping Agent Code"),
                                                                              Code = field("Shipping Agent Service Code"),
                                                                              "BET FN Country Region Code" = field("Shipping Country/Region Code"),
                                                                              "BET FN Exit Point Code" = field("Exit Point")));
            Caption = 'Shipping Agent Service Description';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#36504 pending removal - Reason: unnecessary (will be removed on version 29.1))';
            ObsoleteTag = '26.1';
        }
        field(20; "Shipping Agent Name"; Text[50])
        {

            CalcFormula = lookup("Shipping Agent".Name where(Code = field("Shipping Agent Code")));
            Caption = 'Shipping Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; Comment; Boolean)
        {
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
            MaintainSiftIndex = false;
        }
        key(Key2; "Source Document No.", Finished)
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "Destination Document No.")
        {
            MaintainSiftIndex = false;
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
        //TestField(Finished,false);  //Zum Testen raus TJ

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
            if NoSeries.AreRelated(FashionSetup_GT."Delivery Distribution Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Delivery Distribution Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    trigger OnModify()
    begin
        TestField(Finished, false);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(OldPurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"): Boolean
    var
        PurchaseOrderSplitHeader_LT: Record "BET FN Purchase Order Spt Hdr";
    begin
        PurchaseOrderSplitHeader_LT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Delivery Distribution Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Delivery Distribution Nos.", OldPurchaseOrderSplitHeader_PT."No. Series", PurchaseOrderSplitHeader_LT."No. Series") then begin
            Rec := PurchaseOrderSplitHeader_LT;
            Rec."No." := NoSeries.GetNextNo(PurchaseOrderSplitHeader_LT."No. Series");
            exit(true);
        end;
    end;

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

    procedure UpdatePurchaseOrderSplitLines(PurchaseOrderSplitHeader_PT: Record "BET FN Purchase Order Spt Hdr"; FieldNo_P: Integer)
    var
        PurchaseOrderSplitLine_LT: Record "BET FN Purchase Order Split Ln";
    begin
        PurchaseOrderSplitLine_LT.Reset();
        PurchaseOrderSplitLine_LT.SetRange("Document No.", PurchaseOrderSplitHeader_PT."No.");
        if PurchaseOrderSplitLine_LT.FindSet(true) then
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

