/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232718 "BET FN Picking Proposal Presel"
{

    Caption = 'Picking Proposal Preselection';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Customer Block Reason" = r,
        tabledata "BET FN Pickg Prpsl Presel Dtl" = d,
        tabledata "BET FN Picking Proposal Line" = m,
        tabledata "BET FN Picking Proposal Presel" = rm,
        tabledata "Sales Header" = rm;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Picking Proposal Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = 'Customer,Sales Order,Empty Line';
            OptionMembers = Customer,"Sales Order","Empty Line";
            ToolTip = 'Specifies the Line Type.';
        }
        field(10; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if ("Line Type" = const(Customer)) Customer."No."
            else
            if ("Line Type" = const("Sales Order")) "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the No.';
        }
        field(11; Description; Text[200])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(12; Priority; Integer)
        {
            Caption = 'Priority';
            ToolTip = 'Specifies the Priority.';
        }
        field(13; "Block Allocation"; Boolean)
        {
            Caption = 'Block Allocation';
            ToolTip = 'Specifies the Block Allocation.';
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
            Caption = 'Sales Order Date';
            ToolTip = 'Specifies the Order Date.';
        }
        field(15; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
            ToolTip = 'Specifies the Shipment Date.';
        }
        field(16; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(17; "Sell-to Name"; Text[50])
        {
            Caption = 'Sell-to Name';
            Editable = false;
            ToolTip = 'Specifies the Sell-to Name.';
        }
        field(18; "Fixed Shipment Date"; Boolean)
        {
            Caption = 'Fixed Shipment Date';
            ToolTip = 'Specifies the Fixed Shipment Date.';
        }
        field(20; "Not complete Allocated"; Boolean)
        {

            CalcFormula = exist("BET FN Picking Proposal Line" where("Document No." = field("Document No."),
                                                               "Source No." = field("No."),
                                                               "Qty. not allocated" = filter(> 0)));
            Caption = 'Not complete Allocated';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by Complete Allocated.';
            ObsoleteTag = '29.0';
            ToolTip = 'Specifies the Not complete Allocated.';
        }
        field(21; "Shipping Advice"; Option)
        {
            Caption = 'Shipping Advice';
            OptionCaption = ' ,Partial,Complete';
            OptionMembers = " ",Partial,Complete;
            ToolTip = 'Specifies the Shipping Advice.';
        }
        field(22; "Allocation Comment"; Text[80])
        {
            Caption = 'Allocation Comment';
            ToolTip = 'Specifies the Allocation Comment.';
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
            Caption = 'Ship-to Code';
            TableRelation = if ("Line Type" = const("Sales Order")) "Ship-to Address".Code where("Customer No." = field("Sell-to Customer No."),
                                                                                                Code = field("Ship-to Code"));
            ToolTip = 'Specifies the Ship-to Code.';
        }
        field(25; "Shipping Agent"; Code[10])
        {
            Caption = 'Shipping Agent';
            ToolTip = 'Specifies the Shipping Agent.';
        }
        field(26; "Shipping Agent Name"; Text[50])
        {
            Caption = 'Shipping Agent Name';
            ToolTip = 'Specifies the Shipping Agent Name.';
        }
        field(30; "Customer Group"; Code[20])
        {

            Caption = 'Customer Group';
            TableRelation = "BET FN Customer Group";
        }
        field(50; Allocated; Boolean)
        {
            Caption = 'Allocation Proposal';
            ToolTip = 'Indicates whether the "Allocation Proposal" function has already been executed for this line. To verify whether quantities have actually been allocated, check the "Allocable Quantity", "Not Allocable Quantity" and "Completely Allocated" fields';
        }
        field(51; "Whs. Shipment created"; Boolean)
        {
            Caption = 'Function "Create Warehouse Shipments" executed';
            ToolTip = 'Indicates whether the "Create Warehouse Shipments" function has already been executed for this line. To verify whether warehouse shipment documents were actually created, use the "Warehouse Shipments" action on the document header or check the list of warehouse shipments directly.';
        }
        field(60; "Blocking Code"; Code[10])
        {
            Caption = 'Blocking Code';
            Editable = false;
            TableRelation = "BET FN Customer Block Reason";
            ToolTip = 'Specifies the Blocking Code.';
            trigger OnValidate()
            var
                CustBlockReason_LT: Record "BET FN Customer Block Reason";
                PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
            begin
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
            end;
        }
        field(70; "Blocking Code Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Customer Block Reason".Description where(Code = field("Blocking Code")));
            Caption = 'Blocking Code Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Blocking Code Description.';
        }
        field(80; "Logistic Special Handling"; Boolean)
        {
            Caption = 'Logistic Special Handling';
            ToolTip = 'Specifies the Logistic Special Handling.';
        }
        field(100; "Outstanding Amount (LCY)"; Decimal)
        {
            Caption = 'Outstanding Amount (LCY)';
            ToolTip = 'Specifies the Outstanding Amount (LCY).';
        }
        field(101; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            ToolTip = 'Specifies the Outstanding Quantity.';
        }
        field(102; "Max. Shipment Amount (LCY)"; Decimal)
        {
            Caption = 'Max. Shipment Amount (LCY)';
            ToolTip = 'Specifies the Max. Shipment Amount (LCY).';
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
            Caption = 'Max. Shipment Quantity';
            ToolTip = 'Specifies the Max. Shipment Quantity.';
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
            Caption = 'Allocable Amount (LCY)';
            ToolTip = 'Specifies the Allocable Amount (LCY).';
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
            Caption = 'Allocable Quantity';
            ToolTip = 'Specifies the Allocable Quantity.';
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
            Caption = 'Not Allocable Amount (LCY)';
            ToolTip = 'Specifies the Not Allocable Amount (LCY).';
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
            Caption = 'Not Allocable Quantity';
            ToolTip = 'Specifies the Not Allocable Quantity.';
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
        field(204; "Is Block Order"; Boolean)
        {
            Caption = 'Is Block Order';
            ToolTip = 'Specifies wheather the order is a block order.';
        }
        field(210; "No. of Colours"; Decimal)
        {
            Caption = 'No. of Colours';
            ToolTip = 'Specifies the No. of Colours.';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(211; "No. of Colours 100 %"; Decimal)
        {
            Caption = 'No. of Colours 100 %';
            ToolTip = 'Specifies the No. of Colours 100 %.';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(212; "No. of Colours Threshold Value"; Decimal)
        {
            Caption = 'No. of Colours Threshold Value';
            ToolTip = 'Specifies the No. of Colours Threshold Value.';
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(213; "MinDeliveryAccuracyItem/Colour"; Decimal)
        {
            Caption = 'Min. Delivery Accuracy Item/Colour';
            CalcFormula = min("BET FN Picking Proposal Line"."Delivery Accuracy Item/Colour" where("Document No." = field("Document No."), "Source No." = field("No."), "Sell-to Customer No." = field("Sell-to Customer No."), "Ship-to Code" = field("Ship-to Code")));
            FieldClass = FlowField;
            Editable = false;
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Delivery Accuracy Item/Colour.';
        }
        field(214; "Qty. Allocate 100%"; Decimal)
        {
            Caption = 'Qty. Allocate 100%';
            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("Document No."), "Source No." = field("No."), "Sell-to Customer No." = field("Sell-to Customer No."), "Ship-to Code" = field("Ship-to Code"), "Delivery Accuracy Item/Colour" = const(100)));
            FieldClass = FlowField;
            Editable = false;
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Qty. Allocate 100%.';
        }
        field(215; "Qty. Allocate Threshold Value"; Decimal)
        {
            Caption = 'Qty. Allocate Threshold Value';
            CalcFormula = sum("BET FN Picking Proposal Line".Quantity where("Document No." = field("Document No."), "Source No." = field("No."), "Sell-to Customer No." = field("Sell-to Customer No."), "Ship-to Code" = field("Ship-to Code"), "Delivery Accuracy Item/Colour" = field("Threshold Value Filter")));
            FieldClass = FlowField;
            Editable = false;
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Qty. Allocate Threshold Value.';
        }
        field(217; "Threshold Value Filter"; Decimal)
        {
            Caption = 'Threshold Value Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Threshold Value Filter.';
        }
        field(218; "Completely Allocated"; Boolean)
        {
            Caption = 'Completely Allocated';
            Editable = false;
            ToolTip = 'Indicates whether the allocable quantity is greater than zero and no quantity remains not allocable.';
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
            IncludedFields = "Allocable Amount (LCY)", "Allocable Quantity", "Not Allocable Amount (LCY)", "Not Allocable Quantity";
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
    end;
}
