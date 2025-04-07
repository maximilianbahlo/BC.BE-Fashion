/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079227 "BET FN Warehouse Employees Ext" extends "Warehouse Employees"
{
    actions
    {
        addlast(Processing)
        {
            action("BET FN New Warehouse Employee (copy locations)")
            {
                ApplicationArea = All;
                Caption = 'New Warehouse Employee (copy locations)';
                ToolTip = 'New Warehouse Employee (copy locations)';
                Image = New;

                trigger OnAction()
                var
                    WarehouseEmployeeFunctions_LC: Codeunit "BET FN Warehouse Ee Funcs";
                begin
                    WarehouseEmployeeFunctions_LC.CreateWhseEmployee_FN(Rec);
                end;
            }
        }
        addlast(Category_New)
        {
            actionref("BET FN New Warehouse Employee (copy locations)_Promoted"; "BET FN New Warehouse Employee (copy locations)")
            {
            }
        }
    }
}
