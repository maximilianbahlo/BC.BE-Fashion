table 5407707 "EDI Partner Order Type"
{
    Caption = 'EDI Partner Assigned Order Type';
    LookupPageID = "EDI Partner Order Type";

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "EDI Partner";
        }
        field(2; "Order Type"; Option)
        {
            Caption = 'Order Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(3; "Order Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            TableRelation = "Order Type".Code WHERE(Type = FIELD("Order Type"));
        }
        field(5; "OUT ORDERS Code"; Code[3])
        {
            Caption = 'OUT ORDERS Code';
        }
        field(6; "Create OUT ORDRSP"; Option)
        {
            Caption = 'Create OUT ORDRSP';
            OptionCaption = ' ,Sales Order Release,Whse. Shipment Release';
            OptionMembers = " ","Sales Order Release","Whse. Shipment Creation";
        }
        field(7; "Create OUT PRICAT"; Option)
        {
            Caption = 'Create OUT PRICAT';
            OptionCaption = ' ,Sales Order Release,Whse. Shipment Post';
            OptionMembers = " ","Sales Order Release","Whse. Shipment Post";
        }
        field(8; "Create OUT ORDER"; Option)
        {
            Caption = 'Create OUT ORDERS';
            OptionCaption = 'Manual,Purchase Order Release';
            OptionMembers = Manual,"Purchase Order Release";
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "Order Type", "Order Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    begin
        Error('Verboten.');
    end;
}

