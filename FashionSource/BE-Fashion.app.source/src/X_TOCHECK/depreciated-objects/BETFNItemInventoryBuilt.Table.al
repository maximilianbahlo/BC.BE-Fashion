/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
table 5407530 "BET FN Item Inventory Built"
{
    Caption = 'Item Inventory Built';
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = 'This page is no longer used.';
    ObsoleteTag = '25.3';

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(4; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            TableRelation = "Item Journal Template";
        }
        field(5; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Journal Template Name"));
        }
        field(6; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Location Code", "Posting Date")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Item No.", "Location Code", "Journal Template Name", "Journal Batch Name")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "Journal Template Name", "Journal Batch Name")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

