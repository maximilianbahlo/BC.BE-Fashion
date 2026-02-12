namespace BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Template;

table 5138716 "Process Chain Hdr Tp As"
{
    Caption = 'Process Chain Hdr Tp As';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Line No.';
        }
        field(3; "Template Code"; Code[10])
        {
            Caption = 'Template Code';
            ToolTip = 'Template Code';
            TableRelation = "Process Chain Templ Hdr";
        }
        field(4; "Template Description"; Text[53])
        {
            Caption = 'Template Description';
            ToolTip = 'Template Description';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Process Chain Templ Hdr".Code where(Code = field("Template Code")));
        }
        field(5; Sequence; Integer)
        {
            Caption = 'Sequence';
            ToolTip = 'Sequence';
            BlankZero = true;
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        if Sequence = 0 then
            Sequence := Round("Line No." / 1000, 1);
    end;

}
