/// <summary>
/// [brand]
/// Modules: 
/// </summary>
table 5079227 "BET FN Brands Assigned"
{
    Caption = 'Brands Assigned';
    DataCaptionFields = "Vendor No.", "Brand Code";
    DrillDownPageID = "BET FN Brands Assigned";
    LookupPageID = "BET FN Brands Assigned";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(2; "Brand Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand Code';
            Description = 'USC 30.11.11 Text => Code';
            NotBlank = true;
            TableRelation = "BET FN Brand";
        }
        field(3; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Brand Name"; Text[30])
        {

            CalcFormula = lookup("BET FN Brand".Description where(Code = field("Brand Code")));
            Caption = 'Brand Name';
            Description = 'USC 23.10.13';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Vendor No.", "Brand Code")
        {
            Clustered = true;
        }
        key(Key2; "Brand Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

}

