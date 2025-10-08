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
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Sizes Assigned" = rd;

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
            ObsoleteState = Pending;
            ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
            ObsoleteTag = '26.4';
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
#pragma warning disable AL0432
        key(Key3; "Transfer To Cash Reg.")
#pragma warning restore AL0432
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
            ObsoleteTag = '26.4';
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
#pragma warning disable AL0432
        "Transfer To Cash Reg." := false;
#pragma warning restore AL0432
    end;
}

