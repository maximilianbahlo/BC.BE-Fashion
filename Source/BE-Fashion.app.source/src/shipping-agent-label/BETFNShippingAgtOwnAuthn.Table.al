/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5232721 "BET FN Shipping Agt Own Authn"
{
    // beterna bsf 01.10.2018 - neue Option "Interface Type"::"DHL Express"

    Caption = 'Shipping Agent Label Own Authentication';
    DrillDownPageID = "BET FN Shpg Agt Own Authn";
    LookupPageID = "BET FN Shpg Agt Own Authn";
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    fields
    {
        field(10; "Interface Type"; Enum "BET FN Shipping Agent")
        {
            DataClassification = CustomerContent;
            Caption = 'Interface Type';
        }
        field(20; "Own Auth. Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Own Auth. Type';
            OptionCaption = ' ,Location';
            OptionMembers = " ",Location;
        }
        field(30; "Own Auth. Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Own Auth. Code';
            TableRelation = if ("Own Auth. Type" = CONST(Location)) Location.Code;
        }
        field(210; "UPS Access License No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Access License Number productive';
            ExtendedDatatype = Masked;
        }
        field(211; "UPS Test Access License No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Access License No.';
            ExtendedDatatype = Masked;
        }
        field(250; "UPS User ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS User ID';
        }
        field(251; "UPS Shipper No."; Code[6])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Shipper Number';
        }
        field(260; "UPS Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Password';
            ExtendedDatatype = Masked;
        }
        field(270; "UPS Test User ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test User ID';
        }
        field(271; "UPS Test Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Password';
            ExtendedDatatype = Masked;
        }
        field(272; "UPS Test Shipper No."; Code[6])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Shipper Number';
        }
        field(295; "UPS negotiated Rates"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS negotiated Rates';
        }
    }

    keys
    {
        key(Key1; "Interface Type", "Own Auth. Type", "Own Auth. Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

