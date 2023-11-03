/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232716 "BET FN Picking Proposal Agg"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Picking Proposal Aggregation';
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
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(4; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(5; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(6; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(7; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(10; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(16; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(17; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(19; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(20; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(21; "Source Subtype"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(22; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(24; "Source Document"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document';
            Editable = false;
            OptionCaption = ',Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,,Outbound Transfer';
            OptionMembers = ,"Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order",,"Outbound Transfer";
        }
        field(25; "Source Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(26; "Aggregation Level"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Aggregation Level';
        }
        field(27; "Outst. Qty. in Whse. Shipment"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Outst. Qty. in Whse. Shipment';
            DecimalPlaces = 0 : 5;
        }
        field(28; "Qty. not allocated"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. not allocated';
            DecimalPlaces = 0 : 5;
        }
        field(29; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            Editable = false;
            TableRelation = Customer;
        }
        field(30; "Ship-to Country/Region Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(31; "Sell-to Customer Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer Name';
        }
        field(32; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(33; "Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Date';
        }
        field(34; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(1001; "To Show"; Boolean)
        {
            DataClassification = CustomerContent;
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
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        PickingProposalHeader_LT.Get("Document No.");
        PickingProposalHeader_LT.TestField(Status, PickingProposalHeader_LT.Status::"Preselection created");
        PickingProposalMgt_LC.MarkLinesForDeleteFromAggr(Rec);
    end;
}

