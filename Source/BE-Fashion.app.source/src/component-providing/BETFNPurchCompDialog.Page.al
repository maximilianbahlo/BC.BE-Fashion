page 5407613 "BET FN Purch.Comp.Dialog"
{
    ApplicationArea = All;
    Caption = 'Purch.Comp.Dialog';
    PageType = StandardDialog;

    layout
    {
        area(content)
        {
            field(GetQuantity; GetQuantity)
            {
                ApplicationArea = all;
                Caption = 'Please insert a new quantity';
                ToolTip = 'Specifies the new quantity.';
            }
        }
    }

    procedure GetQuantityFromUser(var Quantity: Decimal)
    begin
        Quantity := GetQuantity
    end;

    procedure SetQuantity(Quantity: Decimal)
    begin
        GetQuantity := Quantity;
    end;

    var
        GetQuantity: Decimal;
}
