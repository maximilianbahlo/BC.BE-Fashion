/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079490 "BET FN IN DESADV Cor Prot"
{
    Caption = 'IN DESADV Correction Protocol';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(3; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
            TableRelation = "Purchase Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                              "Document No." = FIELD("Source No."));
        }
        field(5; EAN; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
        }
        field(6; "Quantity (IN DESADV)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity (IN DESADV)';
            DecimalPlaces = 0 : 5;
        }
        field(10; "IN DESADV No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IN DESADV No.';
            TableRelation = "BET FN IN DESADV Header";
        }
        field(11; "EAN not ordered"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'EAN not ordered';
        }
        field(12; "Quantity (Source Doc.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity (Source Doc.)';
            DecimalPlaces = 0 : 5;
        }
        field(13; "IN DESADV Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IN DESADV Line No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Source No.")
        {
        }
    }

    fieldgroups
    {
    }
}