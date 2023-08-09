/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138662 "BET FN Dependency Mtx Tmplts"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Dependency Matrix Templates';
    CardPageID = "BET FN Dependency Matrix Tmplt";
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
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Sales Value"; Rec."Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Value.';
                }
                field("Cost Value"; Rec."Cost Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Value.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Price.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Sales Value (Margin)"; Rec."Sales Value (Margin)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Value (Margin).';
                }
                field("Cost Value (Margin)"; Rec."Cost Value (Margin)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Value (Margin).';
                }
                field(Margin; Rec.Margin)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Margin.';
                }
                field("CiP Sales Value"; Rec."CiP Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CiP Sales Value.';
                }
                field("CiP Sales Value incl. CiP"; Rec."CiP Sales Value incl. CiP")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CiP Sales Value incl. CiP.';
                }
                field("CiP Change in Prices"; Rec."CiP Change in Prices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CiP Change in Prices.';
                }
            }
        }
    }

    actions
    {
    }
}

