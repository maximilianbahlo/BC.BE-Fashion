/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581077 "BET FN Item Restg Qty Stat"
{
    Caption = 'Item Restacking Quantity Statistic';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }
        field(10; "Location Code 1"; Code[10])
        {
            Caption = 'Location Code 1';
            NotBlank = true;
            TableRelation = Location.Code;
            DataClassification = CustomerContent;
        }
        field(11; "Location Code 2"; Code[10])
        {
            Caption = 'Location Code 2';
            NotBlank = true;
            TableRelation = Location.Code;
            DataClassification = CustomerContent;
        }
        field(13; "From Location Code"; Code[10])
        {
            Caption = 'Give Away Location';
            NotBlank = true;
            TableRelation = Location.Code;
            DataClassification = CustomerContent;
        }
        field(14; "To Location Code"; Code[10])
        {
            Caption = 'Receiving Location';
            NotBlank = true;
            TableRelation = Location.Code;
            DataClassification = CustomerContent;
        }
        field(15; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            DataClassification = CustomerContent;
        }
        field(16; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            DataClassification = CustomerContent;
        }
        field(17; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Give Away/Receiving Quantity';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcInvNew();
            end;
        }
        field(18; "Inventory old"; Decimal)
        {
            BlankZero = true;
            Caption = 'Location Inventory old';
            DecimalPlaces = 0 : 2;
            Editable = false;
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcInvNew();
            end;
        }
        field(19; "Inventory new"; Decimal)
        {
            BlankZero = true;
            Caption = 'Location Inventory new';
            DecimalPlaces = 0 : 2;
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(20; "Item Colour"; Code[80])
        {
            Caption = 'Item Colour';
            DataClassification = CustomerContent;
        }
        field(21; "To Location Count"; Integer)
        {
            BlankZero = true;
            Caption = 'Count Receipt Locations';
            DataClassification = CustomerContent;
        }
        field(22; Direction; Option)
        {
            Caption = 'Direction';
            OptionCaption = ' ,Give Away,Receive';
            OptionMembers = " ","Give Away",Receive;
            DataClassification = CustomerContent;
        }
        field(100; Grouping; Option)
        {
            Caption = 'Grouping';
            OptionCaption = ',Location 1,Location 2,Item Colour';
            OptionMembers = ,"Location 1","Location 2","Item Colour";
            DataClassification = CustomerContent;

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
        field(103; "Code"; Code[50])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Location Code 1", "Location Code 2", "Item Colour")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    local procedure CalcInvNew()
    begin
        if "Location Code 1" = "From Location Code" then
            if Grouping in [Grouping::"Location 1", Grouping::"Item Colour"] then
                "Inventory new" := "Inventory old" - Quantity
            else
                "Inventory new" := "Inventory old" + Quantity
        else
            if Grouping in [Grouping::"Location 1", Grouping::"Item Colour"] then
                "Inventory new" := "Inventory old" + Quantity
            else
                "Inventory new" := "Inventory old" - Quantity;
        if "Inventory new" < 0 then
            "Inventory new" := 0;
    end;
}

