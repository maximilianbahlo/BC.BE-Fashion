/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079309 "BET FN Posting Order Cor Ln"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    //                    Substitute Colour Text => Substitute Colour Description
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen
    // BEDAV USC 22.07.15 Description: Text30 => Text50
    //                    Description 2: Text30 => Text50
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Post. Order Correction Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Posting Order Cor Hdr";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(10; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Substitute,Cancel,New Shipment Date,,,,,Order Text';
            OptionMembers = Substitute,Cancel,"New Shipment Date",,,,,"Order Text";
        }
        field(11; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(12; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(13; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(14; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(15; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(16; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Substitute Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Item No.';
            TableRelation = Item;
        }
        field(21; "Substitute Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Colour';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Substitute Item No."));
        }
        field(22; "Substitute Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Substitute Item No."));
        }
        field(23; "Substitute Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Substitute Size Run"));
        }
        field(25; "Substitute Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Substitute Item No."));
        }
        field(26; "Substitute Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Substitute Item No."),
                                                                                "Colour Code" = FIELD("Substitute Colour")));
            Caption = 'Substitute Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "New Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'New Shipment Date';
        }
        field(30; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(31; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Description = 'BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(40; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
        }
        field(41; "Substitute Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Item No. 2';
        }
        field(42; "Substitute Item Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Item Description';
        }
        field(45; "No. of Correction Entries"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN Posting Order Cor Ent" WHERE("Posted Corr. Document No." = FIELD("Document No."),
                                                                      "Posted Corr. Document Line No." = FIELD("Line No.")));
            Caption = 'No. of Correction Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(46; "Entries Existing"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Entries Existing';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
    begin
        OrderCorrectionMgt_LC.PstCorrLineTextDelete(Rec);
    end;
}

