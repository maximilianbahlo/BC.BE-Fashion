/// <summary>
/// Page BET FN Purch.Comp.Dialog (ID 5407613).
/// </summary>
page 5407613 "BET FN Purch.Comp.Dialog"
{
    ApplicationArea = All;
    Caption = 'Purch.Comp.Dialog';
    PageType = StandardDialog;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field(GetQuantity; GetQuantity)
            {
                Caption = 'Please insert a new quantity';
                ToolTip = 'Specifies the new quantity.';
            }
        }
    }

    /// <summary>
    /// GetQuantityFromUser.
    /// </summary>
    /// <param name="Quantity">VAR Decimal.</param>
    procedure GetQuantityFromUser(var Quantity: Decimal)
    begin
        Quantity := GetQuantity
    end;

    /// <summary>
    /// SetQuantity.
    /// </summary>
    /// <param name="Quantity">Decimal.</param>
    procedure SetQuantity(Quantity: Decimal)
    begin
        GetQuantity := Quantity;
    end;

    var
        GetQuantity: Decimal;
}
