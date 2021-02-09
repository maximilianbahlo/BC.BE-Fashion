/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5407836 "BET FN Shipping Agt Trkg Buf"
{
    // beterna bsf 07.11.2018 Objekt erstellt

    Caption = 'Shipping Agent Label Tracking Buffer';
    TableType = Temporary;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Label Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Label Line No.';
        }
        field(3; "Tracking Line No."; Integer)
        {
            Caption = 'Tracking Line No.';
            DataClassification = CustomerContent;
        }
        field(10; "Package No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Package No.';
        }
        field(9010; "Event Code"; Text[20])
        {
            Caption = 'Event Code';
            DataClassification = CustomerContent;
            Description = 'Rückgabe';
        }
        field(9020; "Shipment Number"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Number';
            Description = 'Rückgabe';
        }
        field(9021; "Tracking-ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Tracking-ID';
            Description = 'Rückgabe';
        }
        field(9040; "Tracking Status"; Text[250])
        {
            Caption = 'Tracking Status';
            DataClassification = CustomerContent;
            Description = 'Rückgabe';
        }
        field(9041; "Tracking Date"; Date)
        {
            Caption = 'Tracking Date';
            DataClassification = CustomerContent;
            Description = 'Rückgabe';
        }
        field(9042; "Tracking Time"; Time)
        {
            Caption = 'Tracking Time';
            DataClassification = CustomerContent;
            Description = 'Rückgabe';
        }
        field(9043; "Tracking City"; Text[100])
        {
            Caption = 'Tracking City';
            DataClassification = CustomerContent;
            Description = 'Rückgabe';
        }
        field(9044; "Tracking Country"; Text[30])
        {
            Caption = 'Tracking Country';
            DataClassification = CustomerContent;
            Description = 'Rückgabe';
        }
        field(9045; "Tracking Recipient"; Text[50])
        {
            Caption = 'Tracking Recipient';
            DataClassification = CustomerContent;
            Description = 'Rückgabe';
        }
        field(9046; "Tracking Recipient Descr."; Text[100])
        {
            Caption = 'Tracking Recipient Descr.';
            DataClassification = CustomerContent;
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

