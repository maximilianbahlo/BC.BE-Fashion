/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079207 "BET FN Sizes Total"
{
    Caption = 'Sizes Total';
    DataCaptionFields = "Code";
    DrillDownPageId = "BET FN Size List";
    LookupPageId = "BET FN Size List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Size.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
        field(4; "Transfer To Cash Reg."; Boolean)
        {
            Caption = 'Transfer To Cash Reg.';
            ToolTip = 'Specifies if size is transfered to Cash Register.';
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

