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

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';

        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "Use Receiving Address"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Receiving Address';
        }
        field(11; "Create Whse. Shpmt. on Release"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Warehouse Shipment on Release';
        }
        field(12; "Require Availability Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Require Availability Check';
        }
        field(13; "In-house Collection"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'In-house Collection';
        }
        field(14; "Default Order Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Order Type';
            TableRelation = "BET FN Order Type";
        }
        field(15; "Default Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(16; "Send E-Mails from BC"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Send Emails from Business Central';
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
