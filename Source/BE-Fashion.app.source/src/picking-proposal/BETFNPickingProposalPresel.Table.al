/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232718 "BET FN Picking Proposal Presel"
{
    // BEDAV FD 26.01.17 Übertragung von Debitorensperre
    // beterna MTH 26.09.18 Kundengruppe

    Caption = 'Picking Proposal Preselection';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Picking Proposal Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Customer,Sales Order,Empty Line';
            OptionMembers = Customer,"Sales Order","Empty Line";
        }
        field(10; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            TableRelation = if ("Line Type" = CONST(Customer)) Customer."No."
            else
            if ("Line Type" = CONST("Sales Order")) "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(11; Description; Text[200])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(12; Priority; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
        }
        field(13; "Block Allocation"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Allocation';

            trigger OnValidate()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
            begin
                TestField(Allocated, false);
                TestField("Whs. Shipment created", false);

                if "Line Type" = "Line Type"::Customer then begin
                    PickingProposalPreselection_LT.Reset();
                    PickingProposalPreselection_LT.SetRange("Document No.", "Document No.");
                    PickingProposalPreselection_LT.SetRange("Sell-to Customer No.", "Sell-to Customer No.");
                    PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
                    PickingProposalPreselection_LT.SetRange(Allocated, false);
                    PickingProposalPreselection_LT.SetRange("Whs. Shipment created", false);
                    PickingProposalPreselection_LT.ModifyAll("Block Allocation", "Block Allocation");
                end;
            end;
        }
        field(14; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Date';
        }
        field(15; "Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date';
        }
        field(16; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
        }
        field(17; "Sell-to Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Name';
            Editable = false;
        }
        field(18; "Fixed Shipment Date"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fixed Shipment Date';
        }
        field(20; "Not complete Allocated"; Boolean)
        {

            CalcFormula = Exist("BET FN Picking Proposal Line" WHERE("Document No." = FIELD("Document No."),
                                                               "Source No." = FIELD("No."),
                                                               "Qty. not allocated" = FILTER(> 0)));
            Caption = 'Not complete Allocated';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Shipping Advice"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Advice';
            OptionCaption = ' ,Partial,Complete';
            OptionMembers = " ",Partial,Complete;
        }
        field(22; "Allocation Comment"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Comment';

            trigger OnValidate()
            var
                SalesHeader_LT: Record "Sales Header";
            begin
                TestField("Line Type", "Line Type"::"Sales Order");
                SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, "No.");
                SalesHeader_LT.Modify();
            end;
        }
        field(23; "Ship-to Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            TableRelation = if ("Line Type" = CONST("Sales Order")) "Ship-to Address".Code WHERE("Customer No." = FIELD("Sell-to Customer No."),
                                                                                                Code = FIELD("Ship-to Code"));
        }
        field(25; "Shipping Agent"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent';
        }
        field(26; "Shipping Agent Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Name';
        }
        field(30; "Customer Group"; Code[20])
        {

            Caption = 'Customer Group';
            DataClassification = CustomerContent;
            Description = 'beterna MTH 26.09.18';
            TableRelation = "BET FN Customer Group";
        }
        field(50; Allocated; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocated';
        }
        field(51; "Whs. Shipment created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Whs. Shipment created';
        }
        field(60; "Blocking Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Blocking Code';
            Description = 'BEDAV FD 26.01.17 TableRelation';
            Editable = false;
            TableRelation = "BET FN Customer Block Reason";

            trigger OnValidate()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                CustBlockReason_LT: Record "BET FN Customer Block Reason";
            begin
                // BEDAV FD 26.01.17...
                TestField(Allocated, false);
                TestField("Whs. Shipment created", false);

                if "Blocking Code" <> xRec."Blocking Code" then begin
                    Validate("Block Allocation", false);
                    if CustBlockReason_LT.Get("Blocking Code") then
                        Validate("Block Allocation", CustBlockReason_LT."Block Allocation");

                    if "Line Type" = "Line Type"::Customer then begin
                        PickingProposalPreselection_LT.Reset();
                        PickingProposalPreselection_LT.SetRange("Document No.", "Document No.");
                        PickingProposalPreselection_LT.SetRange("Sell-to Customer No.", "Sell-to Customer No.");
                        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
                        PickingProposalPreselection_LT.SetRange(Allocated, false);
                        PickingProposalPreselection_LT.SetRange("Whs. Shipment created", false);
                        PickingProposalPreselection_LT.ModifyAll("Blocking Code", "Blocking Code");
                    end;

                    UpdatePickingProposalLine(Rec, FieldName("Blocking Code"));
                end;
                // ...BEDAV FD 26.01.17
            end;
        }
        field(70; "Blocking Code Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Customer Block Reason".Description WHERE(Code = FIELD("Blocking Code")));
            Caption = 'Blocking Code Description';
            Description = 'BEDAV FD 26.01.17 FieldClass + CalcFormula';
            Editable = false;
            FieldClass = FlowField;
        }
        field(80; "Logistic Special Handling"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Logistic Special Handling';
        }
        field(100; "Outstanding Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Amount (LCY)';
        }
        field(101; "Outstanding Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Quantity';
        }
        field(102; "Max. Shipment Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Max. Shipment Amount (LCY)';

            trigger OnLookup()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
            begin
                PickingProposalPreselection_LT.Reset();
                PickingProposalPreselection_LT.SetRange("Document No.", "Document No.");
                PickingProposalPreselection_LT.SetRange("Line No.", "Line No.");
                PickingProposalPreselection_LT.SetRange("Line Type", "Line Type");
                PickingProposalMgt_LC.ShowPickPropDetFromPresel(PickingProposalPreselection_LT);
            end;
        }
        field(103; "Max. Shipment Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Max. Shipment Quantity';

            trigger OnLookup()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
            begin
                PickingProposalPreselection_LT.Reset();
                PickingProposalPreselection_LT.SetRange("Document No.", "Document No.");
                PickingProposalPreselection_LT.SetRange("Line No.", "Line No.");
                PickingProposalPreselection_LT.SetRange("Line Type", "Line Type");
                PickingProposalMgt_LC.ShowPickPropDetFromPresel(PickingProposalPreselection_LT);
            end;
        }
        field(200; "Allocable Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocable Amount (LCY)';

            trigger OnLookup()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
            begin
                PickingProposalPreselection_LT.Reset();
                PickingProposalPreselection_LT.SetRange("Document No.", "Document No.");
                PickingProposalPreselection_LT.SetRange("Line No.", "Line No.");
                PickingProposalPreselection_LT.SetRange("Line Type", "Line Type");
                PickingProposalMgt_LC.ShowPickPropLinesFromPresel(PickingProposalPreselection_LT, 0);  //Show allocated
            end;
        }
        field(201; "Allocable Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocable Quantity';

            trigger OnLookup()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
            begin
                PickingProposalPreselection_LT.Reset();
                PickingProposalPreselection_LT.SetRange("Document No.", "Document No.");
                PickingProposalPreselection_LT.SetRange("Line No.", "Line No.");
                PickingProposalPreselection_LT.SetRange("Line Type", "Line Type");
                PickingProposalMgt_LC.ShowPickPropLinesFromPresel(PickingProposalPreselection_LT, 0);  //Show allocated
            end;
        }
        field(202; "Not Allocable Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Not Allocable Amount (LCY)';

            trigger OnLookup()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
            begin
                PickingProposalPreselection_LT.Reset();
                PickingProposalPreselection_LT.SetRange("Document No.", "Document No.");
                PickingProposalPreselection_LT.SetRange("Line No.", "Line No.");
                PickingProposalPreselection_LT.SetRange("Line Type", "Line Type");
                PickingProposalMgt_LC.ShowPickPropLinesFromPresel(PickingProposalPreselection_LT, 1);  //Show not allocated
            end;
        }
        field(203; "Not Allocable Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Not Allocable Quantity';

            trigger OnLookup()
            var
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
                PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
            begin
                PickingProposalPreselection_LT.Reset();
                PickingProposalPreselection_LT.SetRange("Document No.", "Document No.");
                PickingProposalPreselection_LT.SetRange("Line No.", "Line No.");
                PickingProposalPreselection_LT.SetRange("Line Type", "Line Type");
                PickingProposalMgt_LC.ShowPickPropLinesFromPresel(PickingProposalPreselection_LT, 1);  //Show not allocated
            end;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Line Type")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Outstanding Amount (LCY)")
        {
        }
        key(Key3; "Document No.", "Line Type", "Sell-to Customer No.", "Fixed Shipment Date", "Ship-to Code")
        {
            MaintainSIFTIndex = false;
            SumIndexFields = "Allocable Amount (LCY)", "Allocable Quantity", "Not Allocable Amount (LCY)", "Not Allocable Quantity";
        }
        key(Key4; "Document No.", Priority, "Order Date")
        {
        }
        key(Key5; "Document No.", "Max. Shipment Amount (LCY)")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PickingProposalPreselDet_LT: Record "BET FN Pickg Prpsl Presel Dtl";
    begin
        PickingProposalPreselDet_LT.Reset();
        PickingProposalPreselDet_LT.SetRange("Document No.", "Document No.");
        PickingProposalPreselDet_LT.SetRange("Source Type", 37);
        PickingProposalPreselDet_LT.SetRange("Source No.", "No.");
        PickingProposalPreselDet_LT.DeleteAll();
    end;

    local procedure UpdatePickingProposalLine(var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel"; FieldName_P: Text)
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
    begin
        // BEDAV FD 26.01.17...
        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalPreselection_PT."Document No.");
        PickingProposalLine_LT.SetRange("Source Document", PickingProposalLine_LT."Source Document"::"Sales Order");
        if PickingProposalPreselection_PT."Line Type" = PickingProposalPreselection_PT."Line Type"::"Sales Order" then
            PickingProposalLine_LT.SetRange("Source No.", PickingProposalPreselection_PT."No.");
        PickingProposalLine_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_PT."Sell-to Customer No.");
        PickingProposalLine_LT.SetRange("Ship-to Code", PickingProposalPreselection_PT."Ship-to Code");
        if not PickingProposalPreselection_PT.IsEmpty() then
            case FieldName_P of
                FieldName("Blocking Code"):
                    PickingProposalLine_LT.ModifyAll("Customer Block Reason Code", PickingProposalPreselection_PT."Blocking Code");
            end;
        // ...BEDAV FD 26.01.17
    end;
}

