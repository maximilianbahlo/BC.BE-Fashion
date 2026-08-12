/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138705 "BET FN Material Producer"
{
    Caption = 'Material Producer';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Material Producer";
    DrillDownPageId = "BET FN Material Producer";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
        }
        field(3; "Buy-From Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Buy-From Vendor No.';
        }
        field(4; "Buy-From Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Buy-From Vendor No.")));
            Caption = 'Buy-From Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Buy-From Vendor Name.';
        }
        field(5; Comment; Text[30])
        {
            Caption = 'Comment';
            ToolTip = 'Specifies the Comment.';
        }
        field(6; "Search Name"; Code[30])
        {
            Caption = 'Search Name';
            ToolTip = 'Specifies the Search Name.';
        }
        field(7; "Vendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(9; Type; Option)
        {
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

