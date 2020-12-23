/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407545 "BET FN Item Event Journal"
{
    // [be-commerce]

    Caption = 'Store Event Journal';
    DataCaptionFields = "Event No.", "Item No.", "Source Type", "Source Code";
    DrillDownPageID = "BET FN Item Event Journal";
    LookupPageID = "BET FN Item Event Journal";

    fields
    {
        field(1; "Event No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
        }
        field(2; "Event Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Date';
        }
        field(3; "Event Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Time';
        }
        field(5; "Start Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Time';
        }
        field(6; "End Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'End Time';
        }
        field(7; Error; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error';
        }
        field(8; "Error Text"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
        }
        field(9; "Error Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Source Type';
        }
        field(10; Show; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show';
        }
        field(11; "Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Filter';
        }
        field(12; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(13; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            OptionCaption = 'Item,Item Colour,Item Variant';
            OptionMembers = Item,"Item Colour","Item Variant";
        }
        field(14; "Source Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code';
        }
        field(15; Checked; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Checked';
        }
        field(16; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(17; "Language Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Language Code';
            TableRelation = Language.Code;
        }
        field(18; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
        }
    }

    keys
    {
        key(Key1; "Event No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", Checked)
        {
        }
        key(Key3; Checked, Error)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
    begin
        ItemEventJournal_LT.Reset();
        ItemEventJournal_LT.LockTable();

        if ItemEventJournal_LT.FindLast() then
            "Event No." := ItemEventJournal_LT."Event No." + 1
        else
            "Event No." := 1;
    end;
}

