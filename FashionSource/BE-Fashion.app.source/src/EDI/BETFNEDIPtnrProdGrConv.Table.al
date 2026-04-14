/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5138646 "BET FN EDI Ptnr ProdGrConv"
{

    Caption = 'EDI Product Group Conversion';
    LookupPageId = "BET FN EDI Ptnr ProdGrConv";
    DrillDownPageId = "BET FN EDI Ptnr ProdGrConv";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
#pragma warning disable PC0020
        field(2; "Allocation Type"; Enum "BET FN EDI Allocation Type")
#pragma warning restore PC0020
        {
            Caption = 'Allocation Type';
            ToolTip = 'Specifies the Allocation Type.';
            trigger OnValidate()
            begin
                if "Allocation Type" <> xRec."Allocation Type" then
                    "Allocation No." := '';
            end;
        }
        field(3; "Allocation No."; Code[20])
        {
            Caption = 'Allocation No.';
            TableRelation = if ("Allocation Type" = const(Division)) "BET FN Division".Code
            else
            if ("Allocation Type" = const("Main Waregroup")) "BET FN Main Waregroup".Code
            else
            if ("Allocation Type" = const("Item Category")) "Item Category".Code
            else
            if ("Allocation Type" = const(Item)) Item."No.";
            ToolTip = 'Specifies the Allocation No.';
        }
        field(4; "EDI Partner Product Group"; Text[30])
        {
            Caption = 'EDI Partner Product Group';
            ToolTip = 'Specifies the EDI Partner Product Group.';
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "Allocation Type", "Allocation No.")
        {
            Clustered = true;
        }
        key(Key2; "EDI Partner Product Group")
        {
        }
    }

    fieldgroups
    {
    }
}