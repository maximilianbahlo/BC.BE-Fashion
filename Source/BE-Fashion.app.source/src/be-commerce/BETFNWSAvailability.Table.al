/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407573 "BET FN WS Availability"
{
    // [be-commerce]
    // 
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'E-Commerce Availability';
    DataCaptionFields = "Webshop Channel Code", "Item No.", "Item Variant";
    DrillDownPageID = "BET FN WS Daily Sales Prices";
    LookupPageID = "BET FN WS Daily Sales Prices";

    fields
    {
        field(1; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; "Item Variant"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Artikelvariante';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(4; "Location Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Group';
            TableRelation = "BET FN Location Group";
        }
        field(5; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(6; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = IF ("Item No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."))
            ELSE
            IF ("Item No." = FILTER('')) "BET FN Size Runs Total";
        }
        field(8; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(9; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(10; "Calculate Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculate Date';
        }
        field(11; "Calculate Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculate Time';
        }
        field(12; "Old Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Old Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(13; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Webshop Channel Code", "Item No.", "Item Variant", "Location Group", "Location Code")
        {
            Clustered = true;
            SumIndexFields = Quantity;
        }
    }

    fieldgroups
    {
    }
}

