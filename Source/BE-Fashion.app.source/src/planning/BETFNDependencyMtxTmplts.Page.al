/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138662 "BET FN Dependency Mtx Tmplts"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Dependency Matrix Templates';
    CardPageId = "BET FN Dependency Matrix Tmplt";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Dependency Matrix Tmplt";

    ObsoleteState = Pending;
    ObsoleteTag = '22.3';
    ObsoleteReason = '#19247 Pending removal - page will be removed in future updates';

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Sales Value"; Rec."Sales Value")
                {
                    ToolTip = 'Specifies the Sales Value.';
                }
                field("Cost Value"; Rec."Cost Value")
                {
                    ToolTip = 'Specifies the Cost Value.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ToolTip = 'Specifies the Sales Price.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Sales Value (Margin)"; Rec."Sales Value (Margin)")
                {
                    ToolTip = 'Specifies the Sales Value (Margin).';
                }
                field("Cost Value (Margin)"; Rec."Cost Value (Margin)")
                {
                    ToolTip = 'Specifies the Cost Value (Margin).';
                }
                field(Margin; Rec.Margin)
                {
                    ToolTip = 'Specifies the Margin.';
                }
                field("CiP Sales Value"; Rec."CiP Sales Value")
                {
                    ToolTip = 'Specifies the CiP Sales Value.';
                }
                field("CiP Sales Value incl. CiP"; Rec."CiP Sales Value incl. CiP")
                {
                    ToolTip = 'Specifies the CiP Sales Value incl. CiP.';
                }
                field("CiP Change in Prices"; Rec."CiP Change in Prices")
                {
                    ToolTip = 'Specifies the CiP Change in Prices.';
                }
            }
        }
    }

    actions
    {
    }
}

