pageextension 5079296 "BET FN Vendor Card" extends "Vendor Card"
{
    actions
    {
        addafter("Purchase Journal")
        {
            action("BET FN Init OUT SLSRPT Entries")
            {
                ApplicationArea = All;
                Caption = 'Init OUT SLSRPT Entries';
                ToolTip = 'Init OUT SLSRPT Entries';
                Image = InsertBalanceAccount;

                trigger OnAction()
                var
                    BETFNOUTSLSRPTMgt: Codeunit "BET FN OUT SLSRPT Mgt";
                begin
                    BETFNOUTSLSRPTMgt.InitializeOutSlsrptEntry(Rec."No.");
                end;
            }
        }
    }
}