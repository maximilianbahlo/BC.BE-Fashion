table 5079207 "Sizes Total"
{
    Caption = 'Sizes Total';
    DataCaptionFields = "Code";
    DrillDownPageID = "Size List";
    LookupPageID = "Size List";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; Sequence; Integer)
        {
            Caption = 'Sequence';
        }
        field(4; "Transfer To Cash Reg."; Boolean)
        {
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
        SizesAssigned_LT: Record "Sizes Assigned";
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

