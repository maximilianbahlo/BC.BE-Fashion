pageextension 5407718 "Payment Methods Ext" extends "Payment Methods"
{
    layout
    {
        addafter("Bal. Account No.")
        {
            field("Is COD"; "Is COD")
            {
            }
            field("COD Bank Account"; "COD Bank Account")
            {
            }
        }
    }
}
