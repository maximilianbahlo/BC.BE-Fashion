table 5407545 "Item Event Journal"
{
    // BE.Commerce

    Caption = 'Store Event Journal';
    DataCaptionFields = "Event No.", "Item No.", "Source Type", "Source Code";
    DrillDownPageID = "Item Event Journal";
    LookupPageID = "Item Event Journal";

    fields
    {
        field(1; "Event No."; Integer)
        {
            Caption = 'Event No.';
        }
        field(2; "Event Date"; Date)
        {
            Caption = 'Event Date';
        }
        field(3; "Event Time"; Time)
        {
            Caption = 'Event Time';
        }
        field(5; "Start Time"; Time)
        {
            Caption = 'Start Time';
        }
        field(6; "End Time"; Time)
        {
            Caption = 'End Time';
        }
        field(7; Error; Boolean)
        {
            Caption = 'Error';
        }
        field(8; "Error Text"; Text[100])
        {
            Caption = 'Error Text';
        }
        field(9; "Error Source Type"; Integer)
        {
            Caption = 'Error Source Type';
        }
        field(10; Show; Boolean)
        {
            Caption = 'Show';
        }
        field(11; "Filter"; Text[250])
        {
            Caption = 'Filter';
        }
        field(12; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(13; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionCaption = 'Item,Item Colour,Item Variant';
            OptionMembers = Item,"Item Colour","Item Variant";
        }
        field(14; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
        }
        field(15; Checked; Boolean)
        {
            Caption = 'Checked';
        }
        field(16; "Webshop Channel Code"; Code[20])
        {
            Caption = 'Webshop Channel Code';
            TableRelation = "Webshop Channel".Code;
        }
        field(17; "Language Code"; Code[10])
        {
            Caption = 'Language Code';
            TableRelation = Language.Code;
        }
        field(18; "Item No. 2"; Code[20])
        {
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
        ItemEventJournal_LT: Record "Item Event Journal";
    begin
        ItemEventJournal_LT.Reset();
        ItemEventJournal_LT.LockTable();

        if ItemEventJournal_LT.FindLast() then
            "Event No." := ItemEventJournal_LT."Event No." + 1
        else
            "Event No." := 1;
    end;
}

