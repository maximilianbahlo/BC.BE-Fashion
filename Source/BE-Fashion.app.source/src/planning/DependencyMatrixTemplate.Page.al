page 5138660 "Dependency Matrix Template"
{
    Caption = 'Dependency Matrix Template';
    PageType = Card;
    SourceTable = "Dependency Matrix Template";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
            }
            group(Eingaben)
            {
                Caption = 'Eingaben';
                field(Quantity; Quantity)
                {
                    Caption = 'Price Changing';
                    ValuesAllowed = Values, Prices;
                }
                field("Sales Value"; "Sales Value")
                {
                    ValuesAllowed = Quantity, "Sales Price";
                }
                field("Cost Value"; "Cost Value")
                {
                    ValuesAllowed = Quantity, "Unit Price";
                }
                field("Sales Price"; "Sales Price")
                {
                    ValuesAllowed = "Sales Value", Quantity;
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field(Margin; Margin)
                {
                    ValuesAllowed = "Sales Value", "Cost Value";
                }
                field("Sales Value (Margin)"; "Sales Value (Margin)")
                {
                    ValuesAllowed = "Cost Value", Margin;
                }
                field("Cost Value (Margin)"; "Cost Value (Margin)")
                {
                }
            }
            group("Preisänderungen")
            {
                Caption = 'Preisänderungen';
                field("CiP Sales Value incl. CiP"; "CiP Sales Value incl. CiP")
                {
                    ValuesAllowed = "Sales Value", "Change in Prices";
                }
                field("CiP Sales Value"; "CiP Sales Value")
                {
                }
                field("CiP Change in Prices"; "CiP Change in Prices")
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

