/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138660 "BET FN Dependency Matrix Tmplt"
{

    Caption = 'Dependency Matrix Template';
    PageType = Card;
    SourceTable = "BET FN Dependency Matrix Tmplt";
    UsageCategory = None;

    ObsoleteState = Pending;
    ObsoleteTag = '22.3';
    ObsoleteReason = '#19247 Pending removal - page will be removed in future updates';
    ApplicationArea = All;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
            group(Eingaben)
            {
                Caption = 'Input';
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Price Changing';
                    ValuesAllowed = Values, Prices;
                }
                field("Sales Value"; Rec."Sales Value")
                {
                    ValuesAllowed = Quantity, "Sales Price";
                }
                field("Cost Value"; Rec."Cost Value")
                {
                    ValuesAllowed = Quantity, "Unit Price";
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ValuesAllowed = "Sales Value", Quantity;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field(Margin; Rec.Margin)
                {
                    ValuesAllowed = "Sales Value", "Cost Value";
                }
                field("Sales Value (Margin)"; Rec."Sales Value (Margin)")
                {
                    ValuesAllowed = "Cost Value", Margin;
                }
                field("Cost Value (Margin)"; Rec."Cost Value (Margin)")
                {
                }
            }
            group("Preisänderungen")
            {
                Caption = 'Price Changes';
                field("CiP Sales Value incl. CiP"; Rec."CiP Sales Value incl. CiP")
                {
                    ValuesAllowed = "Sales Value", "Change in Prices";
                }
                field("CiP Sales Value"; Rec."CiP Sales Value")
                {
                }
                field("CiP Change in Prices"; Rec."CiP Change in Prices")
                {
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

