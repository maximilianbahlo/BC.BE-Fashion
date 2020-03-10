page 5138662 "Dependency Matrix Templates"
{
    Caption = 'Dependency Matrix Templates';
    CardPageID = "Dependency Matrix Template";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Dependency Matrix Template";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Sales Value"; "Sales Value")
                {
                }
                field("Cost Value"; "Cost Value")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Sales Price"; "Sales Price")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Sales Value (Margin)"; "Sales Value (Margin)")
                {
                }
                field("Cost Value (Margin)"; "Cost Value (Margin)")
                {
                }
                field(Margin; Margin)
                {
                }
                field("CiP Sales Value"; "CiP Sales Value")
                {
                }
                field("CiP Sales Value incl. CiP"; "CiP Sales Value incl. CiP")
                {
                }
                field("CiP Change in Prices"; "CiP Change in Prices")
                {
                }
            }
        }
    }

    actions
    {
    }
}

