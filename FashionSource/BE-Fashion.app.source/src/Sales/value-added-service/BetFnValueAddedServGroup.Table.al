/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
table 5594072 "BET FN Value Added Serv. Group"
{
    // version FN,VAS

    Caption = 'Value Added Service Group';
    DrillDownPageId = "BET FN Value Added Serv. Group";
    LookupPageId = "BET FN Value Added Serv. Group";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "BET FN Value Added Serv.GrLine" = rd;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ValueAddedServGrLine: Record "BET FN Value Added Serv.GrLine";
    begin
        ValueAddedServGrLine.Reset();
        ValueAddedServGrLine.SetRange("VAS Group Code", Rec."Code");
        if not ValueAddedServGrLine.IsEmpty() then
            ValueAddedServGrLine.DeleteAll();
    end;
}

