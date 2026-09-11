namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Interface;
using Microsoft.Inventory.Item;

pageextension 5079292 ProcChainItemCard extends "Item Card"
{

    actions
    {
        addafter("Substituti&ons")
        {
            action(BETFNProcessChain)
            {
                AccessByPermission = tabledata "Process Chain Hdr" = r;
                ApplicationArea = All;
                Caption = 'Process Chain';
                ToolTip = 'Process Chain';
                Image = TaskList;
                trigger OnAction()
                var
                    ProcessChainFacade: Codeunit "Process Chain Facade";
                begin
                    ProcessChainFacade.CreateProcessChain(Rec, true, true, true);
                end;
            }
        }
    }

}