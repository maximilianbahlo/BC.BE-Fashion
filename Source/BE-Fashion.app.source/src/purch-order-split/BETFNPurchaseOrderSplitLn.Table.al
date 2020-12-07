/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
table 5407651 "BET FN Purchase Order Split Ln"
{
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Purchase Order Split Line';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Purchase Order Spt Hdr";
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
            OptionCaption = 'Possible Quantity for Split Order,Outst. Quantity in Source Purchase Order,Quantity for Split Order,----------';
            OptionMembers = "Possible Quantity for Split Order","Outst. Quantity in Source Purchase Order","Quantity for Split Order",Separator;
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(5; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(8; "Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
        }
        field(9; "Planned Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Planned Shipment Date';

            trigger OnValidate()
            begin
                if ("Planned Shipment Date" <> 0D) then
                    Validate("Expected Receipt Date", CalcDate("Lead Time Calculation", "Planned Shipment Date"));
            end;
        }
        field(10; "Lead Time Calculation"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Time';

            trigger OnValidate()
            begin
                Validate("Planned Shipment Date");
            end;
        }
        field(13; "Item Descritption"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Descritption';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 20.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Realized Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Shipment Date';
        }
        field(16; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(17; "Destination Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Document No.';
        }
        field(18; Finished; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finished';
        }
        field(101; "Variant 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 1';
        }
        field(102; "Variant 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 2';
        }
        field(103; "Variant 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 3';
        }
        field(104; "Variant 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 4';
        }
        field(105; "Variant 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 5';
        }
        field(106; "Variant 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 6';
        }
        field(107; "Variant 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 7';
        }
        field(108; "Variant 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 8';
        }
        field(109; "Variant 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 9';
        }
        field(110; "Variant 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 10';
        }
        field(111; "Variant 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 11';
        }
        field(112; "Variant 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 12';
        }
        field(113; "Variant 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 13';
        }
        field(114; "Variant 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 14';
        }
        field(115; "Variant 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 15';
        }
        field(116; "Variant 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 16';
        }
        field(117; "Variant 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 17';
        }
        field(118; "Variant 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 18';
        }
        field(119; "Variant 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 19';
        }
        field(120; "Variant 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant 20';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
    begin
        PurchaseOrderSplitEntry_LT.Reset();
        PurchaseOrderSplitEntry_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        PurchaseOrderSplitEntry_LT.SetRange("Document No.", "Document No.");
        if not PurchaseOrderSplitEntry_LT.IsEmpty() then
            PurchaseOrderSplitEntry_LT.DeleteAll();
    end;
}

