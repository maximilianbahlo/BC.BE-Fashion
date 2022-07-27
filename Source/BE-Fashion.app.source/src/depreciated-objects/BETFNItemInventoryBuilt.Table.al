/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
table 5407530 "BET FN Item Inventory Built"
{
    Caption = 'Item Inventory Built';
    Description = 'FN,INV';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(4; "Journal Template Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Journal Template Name';
            TableRelation = "Item Journal Template";
        }
        field(5; "Journal Batch Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Journal Template Name"));
        }
        field(6; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Location Code", "Posting Date")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
        key(Key2; "Item No.", "Location Code", "Journal Template Name", "Journal Batch Name")
        {
            MaintainSIFTIndex = false;
        }
        key(Key3; "Journal Template Name", "Journal Batch Name")
        {
            MaintainSIFTIndex = false;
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

