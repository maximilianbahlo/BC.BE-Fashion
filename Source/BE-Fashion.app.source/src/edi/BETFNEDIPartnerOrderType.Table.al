/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407707 "BET FN EDI Partner Order Type"
{
    Caption = 'EDI Partner Assigned Order Type';
    LookupPageID = "BET FN EDI Partner Order Type";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(2; "Order Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(3; "Order Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
            TableRelation = "BET FN Order Type".Code WHERE(Type = FIELD("Order Type"));
        }
        field(5; "OUT ORDERS Code"; Code[3])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT ORDERS Code';
        }
        field(6; "Create OUT ORDRSP"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT ORDRSP';
            OptionCaption = ' ,Sales Order Release,Whse. Shipment Release';
            OptionMembers = " ","Sales Order Release","Whse. Shipment Creation";
        }
        field(7; "Create OUT PRICAT"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT PRICAT';
            OptionCaption = ' ,Sales Order Release,Whse. Shipment Post';
            OptionMembers = " ","Sales Order Release","Whse. Shipment Post";
        }
        field(8; "Create OUT ORDER"; Option)
        {
            DataClassification = CustomerContent;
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