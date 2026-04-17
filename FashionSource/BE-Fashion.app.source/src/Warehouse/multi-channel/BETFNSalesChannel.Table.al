/// <summary>
/// [multi-channel]
/// Modules: 
/// </summary>
table 5079296 "BET FN Sales Channel"
{
    Caption = 'Sales Channel';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Sales Channels";
    DrillDownPageId = "BET FN Sales Channels";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the value of the Code field.';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the value of the Description field.';
        }
        field(10; "Use Receiving Address"; Boolean)
        {
            Caption = 'Use Receiving Address';
            ToolTip = 'Specifies whether to use the Receiving Address.';
        }
        field(11; "Create Whse. Shpmt. on Release"; Boolean)
        {
            Caption = 'Create Warehouse Shipment on Release';
            ToolTip = 'Specifies that a Warehouse Shipment is created automatically on Release. Locations used in combination with this Sales Channel need to have the "Require Shipment" flag.';
        }
        field(12; "Require Availability Check"; Boolean)
        {
            Caption = 'Require Availability Check';
            ToolTip = 'Specifies that orders created via this Sales Channel require an availability check before they can be released.';
        }
        field(13; "In-house Collection"; Boolean)
        {
            Caption = 'In-house Collection';
            ToolTip = 'Specifies that the wares will be collected in-house, so they do not need to leave the store.';
        }
        field(14; "Default Order Type"; Code[10])
        {
            Caption = 'Default Order Type';
            TableRelation = "BET FN Order Type";
            ToolTip = 'Specifies the Order Type (variable) to use when creating Sales Orders via this Sales Channel.';
        }
        field(15; "Default Shipping Agent Code"; Code[10])
        {
            Caption = 'Default Shipping Agent Code';
            TableRelation = "Shipping Agent";
            ToolTip = 'Specifies the Shipping Agent Code to use when creating Sales Orders via this Sales Channel.';
        }
        field(16; "Send Mails from BC"; Boolean)
        {
            Caption = 'Send Emails from Business Central';
            ToolTip = 'Specifies whether to send emails directly from Business Central.';
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
