/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
table 5232721 "Ship. Agent own Authentication"
{
    // beterna bsf 01.10.2018 - neue Option "Interface Type"::"DHL Express"

    Caption = 'Ship. Agent own Authentication';
    DrillDownPageID = "Ship. Agent own Authentication";
    LookupPageID = "Ship. Agent own Authentication";

    fields
    {
        field(10; "Interface Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Interface Type';
            OptionCaption = ' ,DHL Intraship,DPD Cloud,UPS,GLS,Core DPD,DHL Versenden,Post CH,DHL Express';
            OptionMembers = " ","DHL Intraship","DPD Cloud",UPS,GLS,"Core DPD","DHL Versenden","Post CH","DHL Express";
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
            TableRelation = IF ("Own Auth. Type" = CONST(Location)) Location.Code;
        }
        field(210; "UPS Access License No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Access License Number productive';
            Description = 'UPS';
            ExtendedDatatype = Masked;
        }
        field(211; "UPS Test Access License No."; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Access License No.';
            Description = 'UPS';
            ExtendedDatatype = Masked;
        }
        field(250; "UPS User ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS User ID';
            Description = 'UPS';
        }
        field(251; "UPS Shipper No."; Code[6])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Shipper Number';
            Description = 'UPS';
        }
        field(260; "UPS Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Password';
            Description = 'UPS';
            ExtendedDatatype = Masked;
        }
        field(270; "UPS Test User ID"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test User ID';
            Description = 'UPS';
        }
        field(271; "UPS Test Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Password';
            Description = 'UPS';
            ExtendedDatatype = Masked;
        }
        field(272; "UPS Test Shipper No."; Code[6])
        {
            DataClassification = CustomerContent;
            Caption = 'UPS Test Shipper Number';
            Description = 'UPS';
        }
        field(295; "UPS negotiated Rates"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'UPS negotiated Rates';
            Description = 'UPS';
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

