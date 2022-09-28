/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5232713 "BET FN Shipping Agent Trkg Evt"
{
    Caption = 'Shipping Agent Tracking No. Event';
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(9010; "Event Code"; Text[20])
        {
            Caption = 'Event Code';
            DataClassification = CustomerContent;
        }
        field(9020; "Shipment Number"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Number';
        }
        field(9040; "Tracking Status"; Text[250])
        {
            Caption = 'Tracking Status';
            DataClassification = CustomerContent;
        }
        field(9041; "Tracking Date"; Date)
        {
            Caption = 'Tracking Date';
            DataClassification = CustomerContent;
        }
        field(9042; "Tracking Time"; Time)
        {
            Caption = 'Tracking Time';
            DataClassification = CustomerContent;
        }
        field(9043; "Tracking City"; Text[100])
        {
            Caption = 'Tracking City';
            DataClassification = CustomerContent;
        }
        field(9044; "Tracking Country"; Text[30])
        {
            Caption = 'Tracking Country';
            DataClassification = CustomerContent;
        }
        field(9045; "Tracking Recipient"; Text[50])
        {
            Caption = 'Tracking Recipient';
            DataClassification = CustomerContent;
        }
        field(9046; "Tracking Recipient Descr."; Text[100])
        {
            Caption = 'Tracking Recipient Descr.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

