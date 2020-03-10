table 5232716 "Picking Proposal Aggregation"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Picking Proposal Aggregation';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Picking Proposal Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(5; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(6; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(7; "EAN-Code"; Code[20])
        {
            Caption = 'EAN-Code';
            TableRelation = EAN;
            ValidateTableRelation = false;
        }
        field(10; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(16; Colour; Code[35])
        {
            Caption = 'Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(17; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(19; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(20; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(21; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            Editable = false;
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(22; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(24; "Source Document"; Option)
        {
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
        }
        field(25; "Source Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(26; "Aggregation Level"; Integer)
        {
            Caption = 'Aggregation Level';
        }
        field(27; "Outst. Qty. in Whse. Shipment"; Decimal)
        {
            BlankZero = true;
            Caption = 'Outst. Qty. in Whse. Shipment';
            DecimalPlaces = 0 : 5;
        }
        field(28; "Qty. not allocated"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. not allocated';
            DecimalPlaces = 0 : 5;
        }
        field(29; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
        }
        field(30; "Ship-to Country/Region Code"; Code[10])
        {
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(31; "Sell-to Customer Name"; Text[50])
        {
            Caption = 'Sell-to Customer Name';
        }
        field(32; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
        }
        field(33; "Order Date"; Date)
        {
            Caption = 'Order Date';
        }
        field(34; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(1001; "To Show"; Boolean)
        {
            Caption = 'To Show';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Aggregation Level", "To Show", "Source Type", "Source Subtype", "Source No.", "Item No.", "Location Code")
        {
        }
        key(Key3; "Document No.", "Aggregation Level", "Source Type", "Source Subtype", "Source No.", "Item No.", "Location Code")
        {
        }
        key(Key4; "Document No.", "Item No.", "Source No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PickingProposalHeader_LT: Record "Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
    begin
        PickingProposalHeader_LT.Get("Document No.");
        PickingProposalHeader_LT.TestField(Status, PickingProposalHeader_LT.Status::"Preselection created");
        PickingProposalMgt_LC.MarkLinesForDeleteFromAggr(Rec);
    end;
}

