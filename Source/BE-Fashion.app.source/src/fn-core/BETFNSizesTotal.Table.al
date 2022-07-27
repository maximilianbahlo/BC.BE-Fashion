/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079207 "BET FN Sizes Total"
{
    Caption = 'Sizes Total';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Size List";
    LookupPageID = "BET FN Size List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Sequence; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
        }
        field(4; "Transfer To Cash Reg."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer To Cash Reg.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; Sequence, "Code")
        {
        }
        key(Key3; "Transfer To Cash Reg.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetRange(Size, Code);
        SizesAssigned_LT.DeleteAll(true);
    end;

    trigger OnModify()
    begin
        "Transfer To Cash Reg." := false;
    end;
}

