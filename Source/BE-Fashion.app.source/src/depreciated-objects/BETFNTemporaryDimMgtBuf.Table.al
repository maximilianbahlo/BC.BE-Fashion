/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
table 5079402 "BET FN Temporary Dim Mgt Buf"
{
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell

    Caption = 'Temp DimMgm Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Key';
        }
        field(2; TableID_P; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Table ID';
        }
        field(3; DocumentType_P; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
        }
        field(4; DocumentNo_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(5; LineNo_P; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(6; OrderTypeType_P; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type Type';
        }
        field(7; OrderType_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type';
        }
        field(8; Country_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Country';
        }
        field(9; ItemNo_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
        }
        field(10; Quality_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality';
        }
        field(11; ReasonCode_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason Code';
        }
        field(12; Agent_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
        }
        field(13; Season_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
        }
        field(14; LocationCode_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
        }
        field(15; Brand_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
        }
        field(16; PostenArt_P; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry Type';
        }
        field(17; GlobalDim_1_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Global Dimension 1 Code';
        }
        field(18; GlobalDim_2_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Global Dimension 2 Code';
        }
        field(19; NewLocationCode_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'New Location Code';
        }
        field(20; NewQuality_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'New Quality';
        }
        field(21; NewGlobalDim_1_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'New Global Dimension 1 Code';
        }
        field(22; NewGlobalDim_2_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'New Global Dimension 1 Code';
        }
        field(23; JNLTemplName_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'JNL Template Name';
        }
        field(24; JNLBatchName_P; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'JNL Batch Name';
        }
        field(25; SizeRun_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
        }
        field(26; Finish_P; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Finish';
        }
        field(27; Colour_P; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
        }
    }

    keys
    {
        key(Key1; "Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

