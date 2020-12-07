/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138662 "BET FN Dependency Mtx Tmplts"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Dependency Matrix Templates';
    CardPageID = "BET FN Dependency Matrix Tmplt";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Dependency Matrix Tmplt";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Sales Value"; "Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Value.';
                }
                field("Cost Value"; "Cost Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Value.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Sales Price"; "Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Price.';
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Sales Value (Margin)"; "Sales Value (Margin)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Value (Margin).';
                }
                field("Cost Value (Margin)"; "Cost Value (Margin)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Value (Margin).';
                }
                field(Margin; Margin)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Margin.';
                }
                field("CiP Sales Value"; "CiP Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CiP Sales Value.';
                }
                field("CiP Sales Value incl. CiP"; "CiP Sales Value incl. CiP")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CiP Sales Value incl. CiP.';
                }
                field("CiP Change in Prices"; "CiP Change in Prices")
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

