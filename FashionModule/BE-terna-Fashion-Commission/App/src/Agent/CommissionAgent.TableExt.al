namespace BeTerna.Fashion.Commission.Agent;

using BeTerna.Fashion.Commission.Setup;

tableextension 5595063 CommissionAgent extends "BET FN Agent"
{
    fields
    {
        field(5595062; "BETFN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            ToolTip = 'Specifies the Commission Code.';
            TableRelation = Commission;

            trigger OnValidate()
            begin
#pragma warning disable PC0037
                Rec."BETFN Commission Rate" := 0;
#pragma warning restore PC0037
            end;
        }
        field(5595063; "BETFN Commission Rate"; Decimal)
        {
            BlankZero = true;
            DataClassification = CustomerContent;
            Caption = 'Commission %';
            ToolTip = 'Specifies the value of the Commission % field.';
            AutoFormatType = 0;

            trigger OnValidate()
            begin
#pragma warning disable PC0037
                Rec."BETFN Commission Code" := '';
#pragma warning restore PC0037
            end;
        }
    }
}