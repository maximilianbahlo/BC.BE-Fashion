namespace BeTerna.Fashion.Commission.Agent;

using BeTerna.Fashion.Commission.Setup;

tableextension 5595064 CommissionAgentsAssigned extends "BET FN Agents Assigned"
{
    fields
    {
        field(5595062; "BETFN Comm Code (Sub Agent)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code (Sub Agent)';
            ToolTip = 'Specifies the Commission Code (Sub Agent).';
            TableRelation = Commission;

            trigger OnValidate()
            begin
#pragma warning disable PC0037
                Rec."BETFN Comm Rate (Sub Agent)" := 0;
#pragma warning restore PC0037
            end;
        }
        field(5595063; "BETFN Comm Rate (Sub Agent)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission % (Sub Agent)';
            ToolTip = 'Specifies the Commission % (Sub Agent).';
            AutoFormatType = 0;

            trigger OnValidate()
            begin
#pragma warning disable PC0037
                Rec."BETFN Comm Code (Sub Agent)" := '';
#pragma warning restore PC0037
            end;
        }
        modify("Sub Agent No.")
        {
            trigger OnAfterValidate()
            begin
                if Rec."Sub Agent No." = '' then begin
                    Rec.Validate("BETFN Comm Code (Sub Agent)", '');
                    Rec.Validate("BETFN Comm Rate (Sub Agent)", 0);
                end;
            end;
        }
    }
}