/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138705 "BET FN Material Producer"
{
    Caption = 'Material Producer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(3; "Buy-From Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(4; "Buy-From Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Buy-From Vendor No.")));
            Caption = 'Buy-From Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; Comment; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
        }
        field(6; "Search Name"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Search Name';
        }
        field(7; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(8; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(9; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Material,Accessoire';
            OptionMembers = Material,Accessoire;
        }
    }

    keys
    {
        key(Key1; Type, "Code", "Start Date")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

}

