/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138699 "BET FN Model Status Mtx Items"
{
    // BEDAV USC 07.10.13 Tabelle für die Spalten in der Page Model Status Matrix

    Caption = 'Item';
    DataCaptionFields = "No.", Description;
    DrillDownPageID = "Item List";
    LookupPageID = "Item List";
    Permissions =;
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
        }
        field(3; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(11; Collection; Code[20])
        {
            DataClassification = CustomerContent;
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

