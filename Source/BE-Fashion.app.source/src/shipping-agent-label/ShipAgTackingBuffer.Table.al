table 5407836 "Ship. Ag. Tacking Buffer"
{
    // beterna bsf 07.11.2018 Objekt erstellt

    Caption = 'Ship. Ag. Label Buffer Line';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Label Line No."; Integer)
        {
            Caption = 'Label Line No.';
        }
        field(3; "Tracking Line No."; Integer)
        {
            Caption = 'Tracking Line No.';
            DataClassification = ToBeClassified;
        }
        field(10; "Package No."; Code[20])
        {
            Caption = 'Package No.';
        }
        field(9010; "Event Code"; Text[20])
        {
            Caption = 'Event Code';
            DataClassification = ToBeClassified;
            Description = 'Rückgabe';
        }
        field(9020; "Shipment Number"; Text[30])
        {
            Caption = 'Shipment Number';
            Description = 'Rückgabe';
        }
        field(9021; "Tracking-ID"; Text[30])
        {
            Caption = 'Tracking-ID';
            Description = 'Rückgabe';
        }
        field(9040; "Tracking Status"; Text[250])
        {
            Caption = 'Tracking Status';
            DataClassification = ToBeClassified;
            Description = 'Rückgabe';
        }
        field(9041; "Tracking Date"; Date)
        {
            Caption = 'Tracking Date';
            DataClassification = ToBeClassified;
            Description = 'Rückgabe';
        }
        field(9042; "Tracking Time"; Time)
        {
            Caption = 'Tracking Time';
            DataClassification = ToBeClassified;
            Description = 'Rückgabe';
        }
        field(9043; "Tracking City"; Text[100])
        {
            Caption = 'Tracking City';
            DataClassification = ToBeClassified;
            Description = 'Rückgabe';
        }
        field(9044; "Tracking Country"; Text[30])
        {
            Caption = 'Tracking Country';
            DataClassification = ToBeClassified;
            Description = 'Rückgabe';
        }
        field(9045; "Tracking Recipient"; Text[50])
        {
            Caption = 'Tracking Recipient';
            DataClassification = ToBeClassified;
            Description = 'Rückgabe';
        }
        field(9046; "Tracking Recipient Descr."; Text[100])
        {
            Caption = 'Tracking Recipient Descr.';
            DataClassification = ToBeClassified;
            Description = 'Rückgabe';
        }
    }

    keys
    {
        key(Key1; "Entry No.", "Label Line No.", "Tracking Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

