/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407715 "BET FN Item Registers Ext" extends "Item Registers"
{
    actions
    {
        addlast(reporting)
        {
            group("BET FN &Reports")
            {
                Caption = '&Reports';
                Image = Register;
                action("BET FN Item Register Quantity")
                {
                    ApplicationArea = All;
                    Caption = 'Item Register - Quantity';
                    Tooltip = 'Item Register - Quantity';
                    Image = ItemRegisters;

                    trigger OnAction()
                    var
                        ItemRegister_LT: Record "Item Register";
                    begin
                        // BSF 26.01.2015 ...
                        ItemRegister_LT := Rec;
                        ItemRegister_LT.SetRecFilter();
                        Report.Run(Report::"Item Register - Quantity", true, true, ItemRegister_LT);
                        // ... BSF 26.01.2015
                    end;
                }
                action("BET FN Item Register Value")
                {
                    ApplicationArea = All;
                    Caption = 'Item Register - Value';
                    Tooltip = 'Item Register - Value';
                    Image = JobRegisters;

                    trigger OnAction()
                    var
                        ItemRegister_LT: Record "Item Register";
                    begin
                        // BSF 26.01.2015 ...
                        ItemRegister_LT := Rec;
                        ItemRegister_LT.SetRecFilter();
                        Report.Run(Report::"Item Register - Value", true, true, ItemRegister_LT);
                        // ... BSF 26.01.2015
                    end;
                }
            }
        }
        addlast(Category_Report)
        {
            actionref("BET FN Item Register Quantity_Promoted"; "BET FN Item Register Quantity")
            {
            }
            actionref("BET FN Item Register Value_Promoted"; "BET FN Item Register Value")
            {
            }
        }
    }
}
