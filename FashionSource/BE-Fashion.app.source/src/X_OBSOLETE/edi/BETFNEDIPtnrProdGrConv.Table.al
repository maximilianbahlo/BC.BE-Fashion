/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407715 "BET FN EDI Ptnr Prod Gr Conv"
{

    Caption = 'EDI Product Group Conversion';
    LookupPageId = "BET FN EDI Ptnr Prod Gr Convs";
    DrillDownPageId = "BET FN EDI Ptnr Prod Gr Convs";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    ObsoleteState = Pending;
    ObsoleteReason = '#37881 Pending removal - new table with Allocation Type enum created: use Be-Fashion-5407715-EDIPtnrProdGrEnum-20250428 feature to switch (will be removed on version 29.0)';
    ObsoleteTag = '26.0';

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(2; "Allocation Type"; Option)
        {
            Caption = 'Allocation Type';
            OptionCaption = 'All Items,,Division,Main Waregroup,Item Category,Item';
            OptionMembers = "All Items",,Division,"Main Waregroup","Item Category",Item;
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