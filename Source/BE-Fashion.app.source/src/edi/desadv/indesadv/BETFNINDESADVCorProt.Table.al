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
            Caption = 'Entry No.';
        }
        field(2; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            TableRelation = "Purchase Line"."Line No." where("Document Type" = const(Order),
                                                              "Document No." = field("Source No."));
        }
        field(5; EAN; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
        }
        field(6; "Quantity (IN DESADV)"; Decimal)
        {
            Caption = 'Quantity (IN DESADV)';
            DecimalPlaces = 0 : 5;
        }
        field(10; "IN DESADV No."; Code[20])
        {
            Caption = 'IN DESADV No.';
            TableRelation = "BET FN IN DESADV Header";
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
            MaintainSiftIndex = false;
        }
        key(Key2; "Source No.")
        {
        }
    }

    fieldgroups
    {
    }
}