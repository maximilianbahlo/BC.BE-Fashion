table 5407551 "Webshop Event Journal"
{
    // BE.Commerce
    // BEDAV SF 16.02.16 new field 15

    Caption = 'Webshop Event Journal';
    DrillDownPageID = "Webshop Event Journal";
    LookupPageID = "Webshop Event Journal";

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
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(5; "Event Type"; Option)
        {
            Caption = 'Event Type';
            OptionCaption = 'Import,Export';
            OptionMembers = Import,Export;
        }
        field(6; "Start Time"; Time)
        {
            Caption = 'Start Time';
        }
        field(7; "End Time"; Time)
        {
            Caption = 'End Time';
        }
        field(8; "Error Text"; Text[50])
        {
            Caption = 'Error Text';
        }
        field(9; "Source Type"; Option)
        {
            Caption = 'Source Type';
            OptionMembers = "Table",TableData,"Page","Report","Codeunit","Query","XMLPort",MenuSuite;
        }
        field(10; "Source No."; Integer)
        {
            Caption = 'Source No.';
        }
        field(11; Show; Boolean)
        {
            Caption = 'Show';
        }
        field(12; "Filter"; Text[250])
        {
            Caption = 'Filter';
        }
        field(13; "Webshop Channel Code"; Code[20])
        {
            Caption = 'Webshop Channel Code';
        }
        field(14; Description; Text[50])
        {
            CalcFormula = Lookup (AllObjWithCaption."Object Caption" WHERE("Object Type" = FIELD("Source Type"),
                                                                           "Object ID" = FIELD("Source No.")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Error Checked"; Boolean)
        {
            Caption = 'Error Checked';
            Description = 'BEDAV SF 16.02.16';
        }
    }

    keys
    {
        key(Key1; "Event No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Has Error", "Error Checked")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        StoreEventJournal_LT: Record "Webshop Event Journal";
    begin
        StoreEventJournal_LT.Reset();
        StoreEventJournal_LT.LockTable();

        if StoreEventJournal_LT.FindLast() then
            "Event No." := StoreEventJournal_LT."Event No." + 1
        else
            "Event No." := 1;
    end;
}

