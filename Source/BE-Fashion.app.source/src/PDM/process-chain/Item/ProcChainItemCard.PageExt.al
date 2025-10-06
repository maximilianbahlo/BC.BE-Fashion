namespace BEFashion.app.source.BEFashion.app.source;

using Microsoft.Inventory.Item;
using BeTerna.PDM.ProcessChain.Interface;

pageextension 5079292 ProcChainItemCard extends "Item Card"
{

    actions
    {
        addafter("Substituti&ons")
        {
            action(BETFNProcessChain)
            {
                ApplicationArea = All;
                Caption = 'Process Chain';
                ToolTip = 'Process Chain';
                Image = TaskList;
                trigger OnAction()
                var
                    ProcessChainItemFacade: Codeunit "Process Chain Item Facade";
                begin
                    ProcessChainItemFacade.CreateProcessChain(Rec, true, true, true);
                end;
            }
        }
        /*
        addafter("BETFNExtDocs_Promoted")
        {
            actionref(BETFNProcessChainNew_Promoted; BETFNProcessChainNew2)
            {
            }
            actionref(BETFNProcessChain_Promoted; BETFNProcessChain2)
            {
            }
        }
        */
    }

}
