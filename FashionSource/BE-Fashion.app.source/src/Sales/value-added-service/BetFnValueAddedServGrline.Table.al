/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
table 5594073 "BET FN Value Added Serv.GrLine"
{
    // version FN,VAS

    Caption = 'Value Added Service Group Line';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Value Added Serv.GrServ";
    DrillDownPageId = "BET FN Value Added Serv.GrServ";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Value Added Service" = r;

    fields
    {
        field(1; "VAS Group Code"; Code[20])
        {
            Caption = 'VAS Group Code';
            TableRelation = "BET FN Value Added Serv. Group";
        }
        field(2; "Value Added Service Code"; Code[20])
        {
            Caption = 'Value Added Service Code';
            NotBlank = true;
            TableRelation = "BET FN Value Added Service";
            ToolTip = 'Specifies the Value Added Service Code.';
            trigger OnValidate()
            var
                ValueAddedService_LT: Record "BET FN Value Added Service";
            begin
                if ValueAddedService_LT.Get("Value Added Service Code") then
                    Sequence := ValueAddedService_LT.Sequence;
            end;
        }
        field(3; "VAS Description"; Text[100])
        {
            CalcFormula = lookup("BET FN Value Added Service".Description where(Code = field("Value Added Service Code")));
            Caption = 'VAS Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the VAS Description.';
        }
        field(4; "VAS Applies-To"; Option)
        {
            CalcFormula = lookup("BET FN Value Added Service"."Applies-To" where(Code = field("Value Added Service Code")));
            Caption = 'VAS Applies-to';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = 'Document,Position';
            OptionMembers = Document,Position;
            ToolTip = 'Specifies the VAS Applies-To.';
        }
        field(5; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Specifies the Sequence.';
        }
    }

    keys
    {
        key(Key1; "VAS Group Code", "Value Added Service Code")
        {
            Clustered = true;
        }
        key(Key2; Sequence)
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }
}

