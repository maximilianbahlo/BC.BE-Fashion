table 5079490 "IN DESADV Correction Protocol"
{
    Caption = 'IN DESADV Correction Protocol';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            TableRelation = "Purchase Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                              "Document No." = FIELD("Source No."));
        }
        field(5; EAN; Code[20])
        {
            Caption = 'EAN';
            TableRelation = EAN;
        }
        field(6; "Quantity (IN DESADV)"; Decimal)
        {
            Caption = 'Quantity (IN DESADV)';
            DecimalPlaces = 0 : 5;
        }
        field(10; "IN DESADV No."; Code[20])
        {
            Caption = 'IN DESADV No.';
            TableRelation = "IN DESADV Header";
        }
        field(11; "EAN not ordered"; Boolean)
        {
            Caption = 'EAN not ordered';
        }
        field(12; "Quantity (Source Doc.)"; Decimal)
        {
            Caption = 'Quantity (Source Doc.)';
            DecimalPlaces = 0 : 5;
        }
        field(13; "IN DESADV Line No."; Integer)
        {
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

