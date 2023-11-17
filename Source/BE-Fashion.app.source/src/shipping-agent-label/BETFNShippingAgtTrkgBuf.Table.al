/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5407836 "BET FN Shipping Agt Trkg Buf"
{
    // beterna bsf 07.11.2018 Objekt erstellt

    Caption = 'Shipping Agent Label Tracking Buffer';
    TableType = Temporary;
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';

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
        }
        field(10; "Package No."; Code[20])
        {
            Caption = 'Package No.';
        }
        #region Retoure
        field(9010; "Event Code"; Text[20])
        {
            Caption = 'Event Code';
        }
        field(9020; "Shipment Number"; Text[30])
        {
            Caption = 'Shipment Number';
        }
        field(9021; "Tracking-ID"; Text[30])
        {
            Caption = 'Tracking-ID';
        }
        field(9040; "Tracking Status"; Text[250])
        {
            Caption = 'Tracking Status';
        }
        field(9041; "Tracking Date"; Date)
        {
            Caption = 'Tracking Date';
        }
        field(9042; "Tracking Time"; Time)
        {
            Caption = 'Tracking Time';
        }
        field(9043; "Tracking City"; Text[100])
        {
            Caption = 'Tracking City';
        }
        field(9044; "Tracking Country"; Text[30])
        {
            Caption = 'Tracking Country';
        }
        field(9045; "Tracking Recipient"; Text[50])
        {
            Caption = 'Tracking Recipient';
        }
        field(9046; "Tracking Recipient Descr."; Text[100])
        {
            Caption = 'Tracking Recipient Descr.';
        }
        #endregion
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

