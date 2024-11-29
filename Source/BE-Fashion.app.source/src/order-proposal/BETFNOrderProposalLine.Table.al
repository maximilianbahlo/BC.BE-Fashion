/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
table 5232711 "BET FN Order Proposal Line"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 22.07.15 Felder "Description" und "Description 2" geändert Text30 => Text50
    // BEDAV LT 05.10.15 Field Vendor No. von Code10 auf Code20
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna MTH 25.07.18 KBS
    // beterna MTH 17.08.18 div. Optmierungen

    Caption = 'Order Proposal Line';
    DrillDownPageId = "BET FN Order Proposal Lines";
    LookupPageId = "BET FN Order Proposal Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Order Proposal No."; Code[20])
        {
            Caption = 'Order Proposal No.';
            Editable = false;
            NotBlank = true;
            TableRelation = "BET FN Order Proposal Header"."No.";
            ToolTip = 'Specifies the Order Proposal No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
            ToolTip = 'Specifies the Line No.';
        }
        field(7; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(8; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            Editable = false;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(9; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            Editable = false;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(11; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            Editable = false;
            TableRelation = Item."No. 2";
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(12; Description; Text[100])
        {
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
            Editable = false;
            ToolTip = 'Specifies the Description.';
        }
        field(13; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
            Editable = false;
            ToolTip = 'Specifies the Description 2.';
        }
        field(14; "Size Sequence"; Integer)
        {
            BlankZero = true;
            Caption = 'Size Sequence';
            MinValue = 0;
            ToolTip = 'Specifies the Size Sequence.';
        }
        field(15; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(16; Size; Code[10])
        {
            Caption = 'Size Code';
            Editable = false;
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the Size.';
        }
        field(17; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(18; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(19; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(21; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            Editable = false;
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(25; "Purch. Unit of Measure"; Code[10])
        {
            Caption = 'Purch. Unit of Measure';
            Description = 'beterna MTH 10.09.18';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Unit of Measure of purchases.';
        }
        field(26; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Description = 'beterna MTH 10.09.18';
            Editable = false;
            InitValue = 1;
            ToolTip = 'Specifies the quantity per Unit of Measure.';
        }
        field(100; "Inventory Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Inventory Quantity.';
        }
        field(101; "Outs. Qty. Sales Order (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Order Outst. Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Outstanding Quantity in Sales Orders (Base).';
        }
        field(102; "Outs. Qty. Purch. Order (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Purch Order Outst. Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Outstanding Quantity in Purchase Orders (Base).';
        }
        field(103; "Outs. Qty. Advice (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Advice Outst. Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Outstanding Quantity in Advices (Base).';
        }
        field(104; "Outs. Qty. To Provide (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Outstanding Qty. To Provide (Base)';
            DecimalPlaces = 0 : 5;
            Description = 'KBS beterna MTH 25.07.18';
            Editable = false;
            ToolTip = 'Specifies the Outstanding Quantity To Provide (Base).';
        }
        field(110; "Balance (Base)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Balance (Base).';
        }
        field(111; Balance; Decimal)
        {
            BlankZero = true;
            Caption = 'Balance (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the Balance.';
        }
        field(120; "Replenishment Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Replenishment Qty.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Replenishment Quantity.';
            trigger OnValidate()
            begin
                TestField("Replenishment Created", false);
                if Sum then begin
                    "Replenishment Qty." := 0;
                    exit;
                end;

                // beterna MTH 17.08.18...
                UpdateSumLine(FieldNo("Replenishment Qty."));
                "Create Replenishment" := "Replenishment Qty." <> 0;
                // ...beterna MTH 17.08.18
            end;
        }
        field(201; "Create Replenishment"; Boolean)
        {
            Caption = 'Create Replenishment';
            ToolTip = 'Specifies if a Replenishment will be created.';
            trigger OnValidate()
            var
                FieldMustNotBeErr: Label 'The field %1 must not be %2.', Comment = '%1, %2';
            begin
                if Sum then begin
                    "Create Replenishment" := false;
                    exit;
                end;
                TestField("Replenishment Created", false);
                if "Create Replenishment" then begin
                    TestField("Vendor No.");
                    if "Replenishment Qty." = 0 then
                        Error(FieldMustNotBeErr, FieldCaption("Replenishment Qty."), 0);
                end;
            end;
        }
        field(202; "Replenishment Created"; Boolean)
        {
            Caption = 'Replenishment Created';
            Editable = false;
            ToolTip = 'Specifies if a Replenishment is Created.';
        }
        field(203; "Replenishment No."; Code[20])
        {
            Caption = 'Replenishment No.';
            Editable = false;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Replenishment No.';
        }
        field(204; "Component Line"; Boolean)
        {

            Caption = 'Component Line';
            Description = 'KBS beterna MTH 25.07.18';
            ToolTip = 'Specifies the Component Line.';
        }
        field(300; Indention; Integer)
        {
            Caption = 'Indention';
        }
        field(301; "Sum"; Boolean)
        {
            Caption = 'Sum';
            Editable = false;
        }
        field(302; "Sum Line No."; Integer)
        {
            Caption = 'Sum Line No.';
        }
    }

    keys
    {
        key(Key1; "Order Proposal No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = "Replenishment Qty.";
        }
        key(Key2; "Item No.", Colour, "Size Run", "Size Sequence", "Location Code")
        {
        }
        key(Key3; "Vendor No.", "Create Replenishment", "Replenishment Created")
        {
        }
        key(Key4; "Sum Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        OrderProposalLine2_LT: Record "BET FN Order Proposal Line";
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
    begin
        TestField("Replenishment Created", false);

        if Sum then begin
            OrderProposalLine_LT.SetCurrentKey("Sum Line No.");
            OrderProposalLine_LT.SetRange("Sum Line No.", "Line No.");
            OrderProposalLine_LT.SetRange("Order Proposal No.", "Order Proposal No.");
            if OrderProposalLine_LT.FindSet() then
                repeat
                    OrderProposalLine2_LT := OrderProposalLine_LT;
                    OrderProposalLine2_LT.TestField("Replenishment Created", false);   // beterna MTH 17.08.18
                    OrderProposalLine2_LT.Delete(false);    // beterna MTH 17.08.18 statt true
                until OrderProposalLine_LT.Next() = 0;
        end else
            UpdateSumLine(0);   // beterna MTH 17.08.18
    end;

    local procedure UpdateSumLine(FieldNo_P: Integer)
    var
        SUMProposalLine_LT: Record "BET FN Order Proposal Line";
    begin
        // beterna MTH 17.08.18
        if Sum then
            exit;
        if "Sum Line No." = 0 then
            exit;

        SUMProposalLine_LT.Get("Order Proposal No.", "Sum Line No.");
        case FieldNo_P of
            FieldNo("Replenishment Qty."):
                begin
                    SUMProposalLine_LT."Replenishment Qty." += "Replenishment Qty." - xRec."Replenishment Qty.";
                    SUMProposalLine_LT."Inventory Quantity" += "Inventory Quantity" - xRec."Inventory Quantity";
                    SUMProposalLine_LT."Outs. Qty. Sales Order (Base)" += "Outs. Qty. Sales Order (Base)" - xRec."Outs. Qty. Sales Order (Base)";
                    SUMProposalLine_LT."Outs. Qty. Purch. Order (Base)" += "Outs. Qty. Purch. Order (Base)" - xRec."Outs. Qty. Purch. Order (Base)";
                    SUMProposalLine_LT."Outs. Qty. Advice (Base)" += "Outs. Qty. Advice (Base)" - xRec."Outs. Qty. Advice (Base)";
                    SUMProposalLine_LT."Outs. Qty. To Provide (Base)" += "Outs. Qty. To Provide (Base)" - xRec."Outs. Qty. To Provide (Base)";
                    SUMProposalLine_LT."Balance (Base)" += "Balance (Base)" - xRec."Balance (Base)";
                end;
            0:    //löschen
                begin
                    SUMProposalLine_LT."Replenishment Qty." -= "Replenishment Qty.";
                    SUMProposalLine_LT."Inventory Quantity" -= "Inventory Quantity";
                    SUMProposalLine_LT."Outs. Qty. Sales Order (Base)" -= "Outs. Qty. Sales Order (Base)";
                    SUMProposalLine_LT."Outs. Qty. Purch. Order (Base)" -= "Outs. Qty. Purch. Order (Base)";
                    SUMProposalLine_LT."Outs. Qty. Advice (Base)" -= "Outs. Qty. Advice (Base)";
                    SUMProposalLine_LT."Outs. Qty. To Provide (Base)" -= "Outs. Qty. To Provide (Base)";
                    SUMProposalLine_LT."Balance (Base)" -= "Balance (Base)";
                end;
        end;
        SUMProposalLine_LT."Create Replenishment" := SUMProposalLine_LT."Replenishment Qty." <> 0;
        SUMProposalLine_LT.Modify();
    end;
}

