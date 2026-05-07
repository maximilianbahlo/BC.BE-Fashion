/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
table 5594084 "BET FN Inventory Val. Ind. Lev"
{
    // version FN,LB

    Caption = 'Inventory Valuation Individual Level';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Inventory Val. Ind. Lev";
    DrillDownPageId = "BET FN Inventory Val. Ind. Lev";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        // field(1; "Reference Type"; Option)
        field(1; "Reference Type"; Enum "BET FN Inventory Val Ref Type")
        {
            Caption = 'Reference Type';
            ToolTip = 'Specifies the Reference Type.';
            // OptionCaption = 'Division,Main Waregroup,Item Category,Item,Item Colour';
            // OptionMembers = Division,"Main Waregroup","Item Category",Item,"Item Colour";

            trigger OnValidate()
            begin
                if "Reference Type" <> xRec."Reference Type" then begin
                    "Source No. 1" := '';
                    "Source No. 2" := '';
                end;
            end;
        }
        field(2; "Source No. 1"; Code[20])
        {
            Caption = 'Source No. 1';
            NotBlank = true;
            TableRelation = if ("Reference Type" = const(Division)) "BET FN Division".Code
            else
            if ("Reference Type" = const("Main Waregroup")) "BET FN Main Waregroup".Code
            else
            if ("Reference Type" = const("Item Category")) "Item Category".Code
            else
            if ("Reference Type" = const(Item)) Item."No."
            else
            if ("Reference Type" = const("Item Colour")) "BET FN Colours Assigned"."Item No.";
            ToolTip = 'Specifies the Source No. 1.';
        }
        field(3; "Source No. 2"; Code[35])
        {
            Caption = 'Source No. 2';
            TableRelation = if ("Reference Type" = const("Item Colour")) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Source No. 1"));
            ToolTip = 'Specifies the Source No. 2.';
        }
        field(10; Level; Integer)
        {
            Caption = 'Level';
            MinValue = 0;
            ToolTip = 'Specifies the Level.';
        }
        field(11; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(12; "Depreciation Pctg"; Decimal)
        {
            Caption = 'Depreciation %';
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the Depreciation %.';
        }
    }

    keys
    {
        key(Key1; "Reference Type", "Source No. 1", "Source No. 2", Level)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Reference Type" = "Reference Type"::"Item Colour" then
            TestField("Source No. 2");
    end;

    trigger OnModify()
    begin
        if "Reference Type" = "Reference Type"::"Item Colour" then
            TestField("Source No. 2");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Not Allowed';
    begin
        Error(RenameNotAllowedErr);
    end;

}

