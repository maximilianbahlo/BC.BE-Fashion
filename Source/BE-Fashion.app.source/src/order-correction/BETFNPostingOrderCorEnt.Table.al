/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079263 "BET FN Posting Order Cor Ent"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    //                    Substitute Colour Text => Substitute Colour Description
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer ³bernommen
    // BEDAV USC 22.07.15 Description: Text30 => Text50
    //                    Description 2: Text30 => Text50
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 03.07.17 OptionCaption ENU vom Feld Source Document Type korrigiert (#948)

    Caption = 'Order Correction Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(7; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(10; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Substitute,Cancel,New Shipment Date,,,,,Order Text';
            OptionMembers = Substitute,Cancel,"New Shipment Date",,,,,"Order Text";
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(12; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(13; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(14; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
        }
        field(15; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        field(16; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "Shipment Date"; Date)
        {
            Caption = 'Shipment Date';
        }
        field(20; "Substitute Item No."; Code[20])
        {
            Caption = 'Substitute Item No.';
            TableRelation = Item;
        }
        field(21; "Substitute Colour"; Code[35])
        {
            Caption = 'Substitute Colour';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Substitute Item No."));
        }
        field(22; "Substitute Size Run"; Code[10])
        {
            Caption = 'Substitute Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Substitute Item No."));
        }
        field(23; "Substitute Size"; Code[10])
        {
            Caption = 'Substitute Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Substitute Size Run"));
        }
        field(25; "Substitute Variant Code"; Code[10])
        {
            Caption = 'Substitute Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Substitute Item No."));
        }
        field(26; "Substitute Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Substitute Item No."),
                                                                                "Colour Code" = field("Substitute Colour")));
            Caption = 'Substitute Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; Description; Text[100])
        {
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(31; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(40; "Source Document Table No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Document Table No.';
        }
        field(41; "Source Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
        }
        field(42; "Source Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(43; "Source Document Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Line No.';
        }
        field(44; "Source Document Sub. Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Subst. Line No.';
        }
        field(45; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Customer,Location';
            OptionMembers = Customer,Location;
        }
        field(46; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = if ("Source Type" = const(Customer)) Customer."No."
            else
            if ("Source Type" = const(Location)) Location.Code;
        }
        field(47; "Source Doc. Quantity Canceled"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Canceled';
            DecimalPlaces = 0 : 5;
        }
        field(48; "Posted Corr. Document No."; Code[20])
        {
            Caption = 'Posted Corr. Document No.';
        }
        field(49; "Posted Corr. Document Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Posted Corr. Document Line No.';
        }
        field(50; "Source No. Name"; Text[100])
        {
            Caption = 'Source No. Name';
        }
        field(51; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(52; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
        }
        field(53; "Created by"; Code[50])
        {
            Caption = 'Created by';
        }
        field(54; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
        }
        field(55; "Substitute Item No. 2"; Code[20])
        {
            Caption = 'Substitute Item No. 2';
        }
        field(56; "Substitute Item Description"; Text[50])
        {
            Caption = 'Substitute Item Description';
        }
        field(57; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
        }
        field(58; "Customer Country"; Code[10])
        {
            Caption = 'Sell-to Customer Country/Region';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Posted Corr. Document No.", "Posted Corr. Document Line No.")
        {
        }
        key(Key3; "Source Document Table No.", "Source Document Type", "Source Document No.", "Source Document Line No.")
        {
        }
        key(Key4; "Posted Corr. Document No.", "Source Document Type", "Source No. Name", Size)
        {
        }
    }

    fieldgroups
    {
    }
}

