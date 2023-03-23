/// <summary>
/// [restacking]
/// </summary>
table 5594116 "BET FN Restacking Statistic"
{
    Caption = 'Restacking Quantity Statistic';
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = 'replace by "BET FN Restacking Stat. Temp"';
    ObsoleteTag = '21.4';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Restacking Header";
        }
        field(10; "Location Code 1"; Code[10])
        {
            Caption = 'Location Code 1';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Location.Code;
        }
        field(15; "Location Code 2"; Code[10])
        {
            Caption = 'Location Code 2';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Location.Code;
        }
        field(20; "Item Colour"; Code[35])
        {
            Caption = 'Item Colour';
            DataClassification = CustomerContent;
        }
        field(21; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            DataClassification = CustomerContent;
        }
        field(22; Size; Code[10])
        {
            Caption = 'Size';
            DataClassification = CustomerContent;
        }
        field(40; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;

            trigger OnValidate()
            begin
                CalcInvNew();
            end;
        }
        field(41; "Inventory old"; Decimal)
        {
            BlankZero = true;
            Caption = 'Location Inventory old';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;

            trigger OnValidate()
            begin
                CalcInvNew();
            end;
        }
        field(42; "Inventory new"; Decimal)
        {
            BlankZero = true;
            Caption = 'Location Inventory new';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(100; Grouping; Option)
        {
            Caption = 'Grouping';
            DataClassification = CustomerContent;
            OptionMembers = ,"Location 1","Location 2","Item Colour","Item Size";
            OptionCaption = ',Location 1,Location 2,Item Colour,Item Size';

            trigger OnValidate()
            begin
                Indentation := Grouping - 1;
            end;
        }
        field(101; Indentation; Integer)
        {
            BlankZero = true;
            Caption = 'Indentation';
            DataClassification = CustomerContent;
        }
        field(102; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(103; "Code"; Code[21])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
        }
        field(200; "From-Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Location.Code;
        }
        field(201; "To-Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Location.Code;
        }
        field(202; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(203; Colour; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(300; "No. of To-Locations"; Integer)
        {
            BlankZero = true;
            Caption = 'No. of To-Locations';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Location Code 1", "Location Code 2", "Item Colour")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    local procedure CalcInvNew()
    begin
        if "Location Code 1" = "From-Location Code" then begin
            if Grouping in [Grouping::"Location 1", Grouping::"Item Colour"] then
                "Inventory new" := "Inventory old" - Quantity
            else
                "Inventory new" := "Inventory old" + Quantity;
        end else
            if Grouping in [Grouping::"Location 1", Grouping::"Item Colour"] then
                "Inventory new" := "Inventory old" + Quantity
            else
                "Inventory new" := "Inventory old" - Quantity;
        if "Inventory new" < 0 then
            "Inventory new" := 0;
    end;
}

