namespace BeTerna.PDM.ProcessChain.Purchase;
using Microsoft.Purchases.Document;
using BeTerna.PDM.ProcessChain.Interface;
using BeTerna.PDM.ProcessChain.Document;

pageextension 5079288 "Proc Chain Purch Order Crd" extends "Purchase Order"
{
    actions
    {
        addafter("F&unctions")
        {
            action(BETFNProcessChainNew)
            {
                ApplicationArea = All;
                Caption = 'Create Process Chain';
                ToolTip = 'Create Process Chain for Purchase Order';
                Image = NewDocument;
                Visible = not BETFNHasProcessChain;

                trigger OnAction()
                var
                    ProcessChainFacade: Codeunit "Process Chain Facade";
                begin
                    ProcessChainFacade.CreateProcessChain(Rec, true, true, true);
                    CurrPage.Update(false);
                end;
            }
            action(BETFNProcessChainShow)
            {
                ApplicationArea = All;
                Caption = 'Show Process Chain';
                ToolTip = 'Show existing Process Chain for Purchase Order';
                Image = View;
                Visible = BETFNHasProcessChain;

                trigger OnAction()
                var
                    ProcessChainFacade: Codeunit "Process Chain Facade";
                begin
                    ProcessChainFacade.OpenProcessChainList(Rec);
                end;
            }

        }
    }

    var
        BETFNHasProcessChain: Boolean;

    trigger OnAfterGetRecord()
    var
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        ProcessChainHdr.SetRange("Source Type", Database::"Purchase Header");
        ProcessChainHdr.SetRange("Source Subtype", Rec."Document Type");
        ProcessChainHdr.SetRange("Source No.", Rec."No.");
        BETFNHasProcessChain := not ProcessChainHdr.IsEmpty();
    end;
}
