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
    DrillDownPageID = "BET FN Order Proposal Lines";
    LookupPageID = "BET FN Order Proposal Lines";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Order Proposal No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Editable = false;
            NotBlank = true;
            TableRelation = "BET FN Order Proposal Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
            Editable = false;
        }
        field(7; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location;
        }
        field(8; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Editable = false;
            TableRelation = Vendor;
        }
        field(9; "Vendor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Name';
            Editable = false;
        }
        field(10; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
        }
        field(11; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            Editable = false;
            TableRelation = Item."No. 2";
        }
        field(12; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
            Editable = false;
        }
        field(13; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
            Editable = false;
        }
        field(14; "Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Size Sequence';
            MinValue = 0;
        }
        field(15; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Editable = false;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(16; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            Editable = false;
            TableRelation = if ("Size Run" = FILTER(<> '')) "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"))
            else
            if ("Size Run" = FILTER(= '')) "BET FN Sizes Total".Code;
        }
        field(17; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            Editable = false;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(18; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
            Editable = false;
        }
        field(19; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(21; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            Editable = false;
            TableRelation = "Item Category";
        }
        field(25; "Purch. Unit of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Unit of Measure';
            Description = 'beterna MTH 10.09.18';
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(26; "Qty. per Unit of Measure"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Description = 'beterna MTH 10.09.18';
            Editable = false;
            InitValue = 1;
        }
        field(100; "Inventory Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(101; "Outs. Qty. Sales Order (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sales Order Outst. Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(102; "Outs. Qty. Purch. Order (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Purch Order Outst. Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(103; "Outs. Qty. Advice (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Advice Outst. Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(104; "Outs. Qty. To Provide (Base)"; Decimal)
        {

            BlankZero = true;
            Caption = 'Outstanding Qty. To Provide (Base)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'KBS beterna MTH 25.07.18';
            Editable = false;
        }
        field(110; "Balance (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Balance (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(111; Balance; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Balance (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(120; "Replenishment Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Replenishment Qty.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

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
            DataClassification = CustomerContent;
            Caption = 'Create Replenishment';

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
            DataClassification = CustomerContent;
            Caption = 'Replenishment Created';
            Editable = false;
        }
        field(203; "Replenishment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment No.';
            Editable = false;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(204; "Component Line"; Boolean)
        {

            Caption = 'Component Line';
            DataClassification = CustomerContent;
            Description = 'KBS beterna MTH 25.07.18';
        }
        field(300; Indention; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indention';
        }
        field(301; "Sum"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sum';
            Editable = false;
        }
        field(302; "Sum Line No."; Integer)
        {
            DataClassification = CustomerContent;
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
        OrderProposalLine_LT: Record "BET FN Order Proposal Line";
        OrderProposalLine2_LT: Record "BET FN Order Proposal Line";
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

