/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407551 "BET FN WS Event Journal"
{
    // [be-commerce]
    // BEDAV SF 16.02.16 new field 15

    Caption = 'Webshop Event Journal';
    DrillDownPageID = "BET FN WS Event Journal";
    LookupPageID = "BET FN WS Event Journal";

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
        field(4; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(5; "Event Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Type';
            OptionCaption = 'Import,Export';
            OptionMembers = Import,Export;
        }
        field(6; "Start Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Time';
        }
        field(7; "End Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'End Time';
        }
        field(8; "Error Text"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Text';
        }
        field(9; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            OptionMembers = "Table",TableData,"Page","Report","Codeunit","Query","XMLPort",MenuSuite;
        }
        field(10; "Source No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(11; Show; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show';
        }
        field(12; "Filter"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Filter';
        }
        field(13; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
        }
        field(14; Description; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = FIELD("Source Type"),
                                                                           "Object ID" = FIELD("Source No.")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Error Checked"; Boolean)
        {
            DataClassification = CustomerContent;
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
        StoreEventJournal_LT: Record "BET FN WS Event Journal";
    begin
        StoreEventJournal_LT.Reset();
        StoreEventJournal_LT.LockTable();

        if StoreEventJournal_LT.FindLast() then
            "Event No." := StoreEventJournal_LT."Event No." + 1
        else
            "Event No." := 1;
    end;
}

