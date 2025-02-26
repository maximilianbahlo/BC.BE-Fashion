/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407707 "BET FN EDI Partner Order Type"
{
    Caption = 'EDI Partner Assigned Order Type';
    LookupPageId = "BET FN EDI Partner Order Type";
    DrillDownPageId = "BET FN EDI Partner Order Type";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(2; "Order Type"; Option)
        {
            Caption = 'Order Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
            ToolTip = 'Specifies the Order Type.';
        }
        field(3; "Order Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            TableRelation = "BET FN Order Type".Code where(Type = field("Order Type"));
            ToolTip = 'Specifies the Order Code.';
        }
        field(5; "OUT ORDERS Code"; Code[3])
        {
            Caption = 'OUT ORDERS Code';
            ToolTip = 'Specifies the OUT ORDERS Code.';
        }
        field(6; "Create OUT ORDRSP"; Option)
        {
            Caption = 'Create OUT ORDRSP';
            OptionCaption = ' ,Sales Order Release,Whse. Shipment Release';
            OptionMembers = " ","Sales Order Release","Whse. Shipment Creation";
            ToolTip = 'Specifies if OUT ORDRSP is created.';
        }
        field(7; "Create OUT PRICAT"; Option)
        {
            Caption = 'Create OUT PRICAT';
            OptionCaption = ' ,Sales Order Release,Whse. Shipment Post';
            OptionMembers = " ","Sales Order Release","Whse. Shipment Post";
            ToolTip = 'Specifies if OUT PRICAT is created.';
        }
        field(8; "Create OUT ORDER"; Option)
        {
            Caption = 'Create OUT ORDERS';
            OptionCaption = 'Manual,Purchase Order Release';
            OptionMembers = Manual,"Purchase Order Release";
            ToolTip = 'Specifies if OUT ORDER is created.';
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