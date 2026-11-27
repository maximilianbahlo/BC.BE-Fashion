namespace BeTerna.Fashion.Commission.Ledger;

using BeTerna.Fashion.Commission.Document;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595070 CommissionCalculationList
{
    ApplicationArea = All;
    Caption = 'Commission Calculation List';
    CardPageId = CommissionCalculation;
    Editable = false;
    PageType = List;
    SourceTable = CommissionCalculationHeader;
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Agent No."; Rec."Agent No.")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Currency Code (Agent)"; Rec."Currency Code (Agent)")
                {
                    ToolTip = 'Specifies the Currency Code (Agent).';
                }
                field("Calculation Period"; Rec."Calculation Period")
                {
                    Editable = false;
                }
                field("Calculated Automatically"; Rec."Calculated Automatically")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079211; Links)
            {
                Visible = false;
            }
            systempart(Control5079208; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

