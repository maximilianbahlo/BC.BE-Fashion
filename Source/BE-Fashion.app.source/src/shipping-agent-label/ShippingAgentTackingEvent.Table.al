table 5232713 "Shipping Agent Tacking Event"
{
    // beterna bsf 07.11.18 Objekt erstellt

    Caption = 'Shipping Agent Tacking No. Event';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(9010; "Event Code"; Text[20])
        {
            Caption = 'Event Code';
            DataClassification = ToBeClassified;
        }
        field(9020; "Shipment Number"; Text[30])
        {
            Caption = 'Shipment Number';
        }
        field(9040; "Tracking Status"; Text[250])
        {
            Caption = 'Tracking Status';
            DataClassification = ToBeClassified;
        }
        field(9041; "Tracking Date"; Date)
        {
            Caption = 'Tracking Date';
            DataClassification = ToBeClassified;
        }
        field(9042; "Tracking Time"; Time)
        {
            Caption = 'Tracking Time';
            DataClassification = ToBeClassified;
        }
        field(9043; "Tracking City"; Text[100])
        {
            Caption = 'Tracking City';
            DataClassification = ToBeClassified;
        }
        field(9044; "Tracking Country"; Text[30])
        {
            Caption = 'Tracking Country';
            DataClassification = ToBeClassified;
        }
        field(9045; "Tracking Recipient"; Text[50])
        {
            Caption = 'Tracking Recipient';
            DataClassification = ToBeClassified;
        }
        field(9046; "Tracking Recipient Descr."; Text[100])
        {
            Caption = 'Tracking Recipient Descr.';
            DataClassification = ToBeClassified;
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

