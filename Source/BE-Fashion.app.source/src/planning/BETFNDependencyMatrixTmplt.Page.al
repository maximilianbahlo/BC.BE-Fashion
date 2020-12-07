/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138660 "BET FN Dependency Matrix Tmplt"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Dependency Matrix Template';
    PageType = Card;
    SourceTable = "BET FN Dependency Matrix Tmplt";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
            }
            group(Eingaben)
            {
                Caption = 'Eingaben';
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Caption = 'Price Changing';
                    ValuesAllowed = Values, Prices;
                }
                field("Sales Value"; "Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Value.';
                    ValuesAllowed = Quantity, "Sales Price";
                }
                field("Cost Value"; "Cost Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Value.';
                    ValuesAllowed = Quantity, "Unit Price";
                }
                field("Sales Price"; "Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Price.';
                    ValuesAllowed = "Sales Value", Quantity;
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field(Margin; Margin)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Margin.';
                    ValuesAllowed = "Sales Value", "Cost Value";
                }
                field("Sales Value (Margin)"; "Sales Value (Margin)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Value (Margin).';
                    ValuesAllowed = "Cost Value", Margin;
                }
                field("Cost Value (Margin)"; "Cost Value (Margin)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Value (Margin).';
                }
            }
            group("Preisänderungen")
            {
                Caption = 'Preisänderungen';
                field("CiP Sales Value incl. CiP"; "CiP Sales Value incl. CiP")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CiP Sales Value incl. CiP.';
                    ValuesAllowed = "Sales Value", "Change in Prices";
                }
                field("CiP Sales Value"; "CiP Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CiP Sales Value.';
                }
                field("CiP Change in Prices"; "CiP Change in Prices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CiP Change in Prices.';
                    ValuesAllowed = "Sales Value", "Sales Value incl. CiP";
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Dummy := Dummy::Dummy1;
    end;

    var
        Dummy: Option Dummy1,Dummy2;
}

