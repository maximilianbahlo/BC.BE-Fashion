/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079490 "BET FN IN DESADV Cor Prot"
{
    Caption = 'IN DESADV Correction Protocol';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN IN DESADV Cor Prot";
    DrillDownPageId = "BET FN IN DESADV Cor Prot";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(2; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Source No.';
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            TableRelation = "Purchase Line"."Line No." where("Document Type" = const(Order),
                                                              "Document No." = field("Source No."));
            ToolTip = 'Specifies the Source Line No.';
        }
        field(5; EAN; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by GTIN. Move to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(7; GTIN; Code[50])
        {
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ToolTip = 'Specifies the GTIN.';
        }
        field(6; "Quantity (IN DESADV)"; Decimal)
        {
            Caption = 'Quantity (IN DESADV)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity (IN DESADV).';
        }
        field(10; "IN DESADV No."; Code[20])
        {
            Caption = 'IN DESADV No.';
            TableRelation = "BET FN IN DESADV Header";
            ToolTip = 'Specifies the IN DESADV No.';
        }
        field(11; "EAN not ordered"; Boolean)
        {
            Caption = 'EAN not ordered';
            ToolTip = 'Specifies if the EAN was not ordered.';
        }
        field(12; "Quantity (Source Doc.)"; Decimal)
        {
            Caption = 'Quantity (Source Doc.)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity in the Source Document.';
        }
        field(13; "IN DESADV Line No."; Integer)
        {
            Caption = 'IN DESADV Line No.';
            ToolTip = 'Specifies the IN DESADV Line No.';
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