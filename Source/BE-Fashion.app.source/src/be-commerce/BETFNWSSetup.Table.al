/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407541 "BET FN WS Setup"
{
    // [be-commerce]
    // 
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'Webshop Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; "Order Type Webshop"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type Webshop';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(3; "Location Group Webshop"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Group Inventory Sale';
            TableRelation = "BET FN Location Group";
        }
        field(4; "Default Webshop Language 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Webshop Language 1';
            TableRelation = Language WHERE("BET FN WS Description Language" = CONST(true));
        }
        field(5; "Default Webshop Language 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Webshop Language 2';
            TableRelation = Language WHERE("BET FN WS Description Language" = CONST(true));
        }
        field(6; "Default Webshop Channel"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Webshop Channel';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(7; "Level Item Webshop Release"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Level Item Webshop Release';
            OptionCaption = 'Item,Colour,,,,Item Variant';
            OptionMembers = Item,Colour,,,,"Item Variant";
        }
        field(100; "Webshop Document Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Document Nos.';
            TableRelation = "No. Series".Code;
        }
        field(101; "Webshop Contact Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Contact Nos.';
            TableRelation = "No. Series".Code;
        }
        field(102; "Extended Webshop Order Check"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Extended Webshop Order Check';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if not Get() then
            Insert();
    end;
}

