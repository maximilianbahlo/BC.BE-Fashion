/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138699 "BET FN Model Status Mtx Items"
{
    // BEDAV USC 07.10.13 Tabelle für die Spalten in der Page Model Status Matrix

    Caption = 'Item';
    DataCaptionFields = "No.", Description;
    DrillDownPageId = "Item List";
    LookupPageId = "Item List";
    Permissions =;
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "No. 2"; Code[20])
        {
            Caption = 'No. 2';
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(10; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(11; Collection; Code[20])
        {
            Caption = 'Collection';
            TableRelation = "BET FN Collection Header";
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description)
        {
        }
    }
}

