namespace BeTerna.PDM.ProcessChain.Purchase;
using Microsoft.Purchases.Document;
using BeTerna.PDM.ProcessChain.Interface;

pageextension 5079289 "Proc Chain Purch Order Lst" extends "Purchase Order List"
{
    actions
    {
        addafter("F&unctions")
        {
            action(BETFNProcessChainNew)
            {
                ApplicationArea = All;
                Caption = 'Process Chain';
                ToolTip = 'Process Chain for Purchase Order';
                Image = Shipment;

                trigger OnAction()
                var
                    ProcessChainPurchFacade: Codeunit "Process Chain Purch Facade";
                begin
                    ProcessChainPurchFacade.CreateProcessChain(Rec, true, true, true);
                end;
            }

        }
    }
}
