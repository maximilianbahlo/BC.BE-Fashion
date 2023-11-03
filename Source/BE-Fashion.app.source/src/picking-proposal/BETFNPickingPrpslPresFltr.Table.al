/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5232726 "BET FN Picking Prpsl Pres Fltr"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna MTH 26.09.18 Felder 208..210

    Caption = 'Picking Proposal Pres. Filter';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Picking Proposal No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Proposal No.';
            TableRelation = "BET FN Picking Proposal Header"."No.";
        }
        field(100; "Item No."; Code[20])
        {

            Caption = 'Item No.';
            FieldClass = FlowFilter;
            TableRelation = Item;
        }
        field(101; "Item No. 2"; Code[20])
        {

            Caption = 'Item No. 2';
            FieldClass = FlowFilter;
            TableRelation = Item."No. 2";
        }
        field(102; "Location Code"; Code[10])
        {

            Caption = 'Location Code';
            FieldClass = FlowFilter;
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(103; Colour; Code[35])
        {

            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
        }
        field(104; "Shipment Date"; Date)
        {

            Caption = 'Shipment Date';
            FieldClass = FlowFilter;
        }
        field(105; "Size Run"; Code[10])
        {

            Caption = 'Size Run Code';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Total";
        }
        field(106; Size; Code[10])
        {

            Caption = 'Size Code';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Sizes Total";
        }
        field(200; "Sales Document No."; Code[20])
        {

            Caption = 'No.';
            FieldClass = FlowFilter;
            TableRelation = "Sales Header"."No." where("Document Type" = filter(Order));
        }
        field(201; "Sell-to Customer No."; Code[20])
        {

            Caption = 'Sell-to Customer No.';
            FieldClass = FlowFilter;
            TableRelation = Customer;
        }
        field(202; "Shipment Method Code"; Code[10])
        {

            Caption = 'Shipment Method Code';
            FieldClass = FlowFilter;
            TableRelation = "Shipment Method";
        }
        field(203; "Ship-to Country/Region Code"; Code[10])
        {

            Caption = 'Ship-to Country/Region Code';
            FieldClass = FlowFilter;
            TableRelation = "Country/Region";
        }
        field(204; "Shipping Agent Code"; Code[10])
        {

            Caption = 'Shipping Agent Code';
            FieldClass = FlowFilter;
            TableRelation = "Shipping Agent";
        }
        field(205; "Order Season"; Code[10])
        {

            Caption = 'Order Season Code';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(206; "Order Type (variable)"; Code[10])
        {

            Caption = 'Order Type (variable)';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(207; "Currency Code"; Code[10])
        {

            Caption = 'Currency Code';
            FieldClass = FlowFilter;
            TableRelation = Currency;
        }
        field(208; "Customer Group"; Code[20])
        {

            Caption = 'Customer Group';
            Description = 'beterna MTH 26.09.18';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Customer Group";
        }
        field(209; Priority; Integer)
        {

            Caption = 'Priority';
            Description = 'beterna MTH 26.09.18';
            FieldClass = FlowFilter;
        }
        field(210; "Salesperson Code"; Code[20])
        {

            Caption = 'Salesperson Code';
            Description = 'beterna MTH 26.09.18';
            FieldClass = FlowFilter;
            TableRelation = "Salesperson/Purchaser";
        }
        field(211; "Final Customer No."; Code[20])
        {
            Caption = 'Final Customer No.';
            FieldClass = FlowFilter;
            TableRelation = Customer;
        }
        field(212; "Final Sales Order No."; Code[20])
        {
            Caption = 'Final Sales Order No.';
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1; "Picking Proposal No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

