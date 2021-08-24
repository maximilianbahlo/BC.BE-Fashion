/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407567 "BET FN WS Order History Line"
{
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Webshop Order History Line';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Entry No.';
            TableRelation = "BET FN WS Order History Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(8; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            NotBlank = true;
            TableRelation = "BET FN WS Channel".Code;
        }
        field(9; "Webshop Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Order No.';
        }
        field(10; "Sales Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No.';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(11; "Sales Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Line No.';
        }
        field(12; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = ',Cancel,Ship,Return,Credit,Invoice';
            OptionMembers = ,Cancel,Ship,Return,Credit,Invoice;
        }
        field(13; "Posted Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Document No.';
        }
        field(14; "Posted Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Document Line No.';
        }
        field(15; "Tracking No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Tracking No.';
        }
        field(16; "Package No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Package No.';
            TableRelation = "BET FN Package Header";
        }
        field(17; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(18; "Item Variant"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Variant';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(19; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."))
            else
            if ("Item No." = FILTER('')) "BET FN Size Runs Total";
        }
        field(20; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(21; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(22; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
        }
        field(23; "Line Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Amount';
            DecimalPlaces = 0 : 2;
        }
        field(24; "Cancel Reason"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason';
            TableRelation = "BET FN Cancel Reason";
        }
        field(25; "Return Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Receipt No.';
            Editable = false;
        }
        field(26; "Return Receipt Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Return Receipt Line No.';
            Editable = false;
        }
        field(27; "Item No. 2"; Code[20])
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
        key(Key1; "Entry No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

