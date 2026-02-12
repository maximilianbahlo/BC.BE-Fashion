/// <summary>
/// [restacking]
/// </summary>
table 5079370 "BET FN Restacking Stat. Temp"
{
    Caption = 'Restacking Quantity Statistic';
    DataClassification = CustomerContent;
    TableType = Temporary;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Restacking Header";
        }
        field(10; "Location Code 1"; Code[10])
        {
            Caption = 'Location Code 1';
            NotBlank = true;
            TableRelation = Location.Code;
        }
        field(15; "Location Code 2"; Code[10])
        {
            Caption = 'Location Code 2';
            NotBlank = true;
            TableRelation = Location.Code;
        }
        field(20; "Item Colour"; Code[35])
        {
            Caption = 'Item Colour';
        }
        field(21; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
        }
        field(22; Size; Code[10])
        {
            Caption = 'Size';
        }
        field(40; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Quantity.';
            trigger OnValidate()
            begin
                CalcInvNew();
            end;
        }
        field(41; "Inventory old"; Decimal)
        {
            BlankZero = true;
            Caption = 'Location Inventory old';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Location Inventory old.';
            trigger OnValidate()
            begin
                CalcInvNew();
            end;
        }
        field(42; "Inventory new"; Decimal)
        {
            BlankZero = true;
            Caption = 'Location Inventory new';
            DecimalPlaces = 0 : 2;
            Editable = false;
            ToolTip = 'Specifies the Location Inventory new.';
        }
        field(100; Grouping; Enum "BET FN Rest. Stat. Grouping")
        {
            Caption = 'Grouping';
            ToolTip = 'Specifies the Grouping.';
            trigger OnValidate()
            begin
                Indentation := Grouping.AsInteger() - 1;
            end;
        }
        field(101; Indentation; Integer)
        {
            BlankZero = true;
            Caption = 'Indentation';
        }
        field(102; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(103; "Code"; Code[21])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(200; "From-Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            NotBlank = true;
            TableRelation = Location.Code;
        }
        field(201; "To-Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            NotBlank = true;
            TableRelation = Location.Code;
        }
        field(202; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
        }
        field(203; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(300; "No. of To-Locations"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of To-Locations';
            ToolTip = 'Specifies the No. of To-Locations.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Location Code 1", "Location Code 2", "Item Colour", "Size Run", Size)
        {
            Clustered = true;
        }
    }

    local procedure CalcInvNew()
    begin
        if "Location Code 1" = "From-Location Code" then begin
            if Grouping in [Grouping::"Location 1", Grouping::"Item Colour", Grouping::"Item Size"] then
                "Inventory new" := "Inventory old" - Quantity
            else
                "Inventory new" := "Inventory old" + Quantity;
        end else
            if Grouping in [Grouping::"Location 1", Grouping::"Item Colour", Grouping::"Item Size"] then
                "Inventory new" := "Inventory old" + Quantity
            else
                "Inventory new" := "Inventory old" - Quantity;

        if "Inventory new" < 0 then
            "Inventory new" := 0;
    end;
}

