/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407558 "BET FN WS Daily Sales Price"
{
    // [be-commerce]
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 16.02.16 new field Price Includes VAT

    Caption = 'E-Commerce Daily Sales Price';
    DataCaptionFields = "Webshop Channel Code", "Item No.", "Item Variant", "Sales Code";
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

            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
            begin
                if ItemVariant_LT.Get("Item No.", "Item Variant") then begin
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                    Colour := ItemVariant_LT."BET FN Colour";
                end else begin
                    "Size Run" := '';
                    Size := '';
                    Colour := '';
                end;
            end;
        }
        field(4; "Sales Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Type';
            OptionCaption = 'Customer,Customer Price Group,All Customers,Campaign';
            OptionMembers = Customer,"Customer Price Group","All Customers",Campaign;
        }
        field(5; "Sales Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Code';
            TableRelation = IF ("Sales Type" = CONST("Customer Price Group")) "Customer Price Group"
            ELSE
            IF ("Sales Type" = CONST(Customer)) Customer
            ELSE
            IF ("Sales Type" = CONST(Campaign)) Campaign;
        }
        field(6; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = IF ("Item No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."))
            ELSE
            IF ("Item No." = FILTER('')) "BET FN Size Runs Total";
        }
        field(7; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(8; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(9; "Calculate Date"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculate Date';
        }
        field(10; "Current Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Current Unit Price';
            DecimalPlaces = 0 : 2;
        }
        field(11; "Old Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Old Unit Price';
            DecimalPlaces = 0 : 2;
        }
        field(12; "Current Label Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Current Label Price';
            DecimalPlaces = 0 : 2;
        }
        field(13; "Old Label Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Old Label Price';
            DecimalPlaces = 0 : 2;
        }
        field(14; Currency; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency';
            TableRelation = Currency;
        }
        field(15; "Item No. 2"; Code[20])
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
        field(16; "Price Includes VAT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Price Includes VAT';
            Description = 'BEDAV SF 16.02.16';
        }
    }

    keys
    {
        key(Key1; "Webshop Channel Code", "Item No.", "Item Variant", "Sales Type", "Sales Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Calculate Date" := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        "Calculate Date" := CurrentDateTime();
    end;
}

