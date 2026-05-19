pageextension 5079285 "BET FN Process Chain Model Crd" extends "BET FN Model Card"
{

    actions
    {
        addafter("BETFNExtDocs")
        {
            action(BETFNProcessChainNew2)
            {
                ApplicationArea = All;
                Caption = 'Process Chain';
                ToolTip = 'Process Chain';
                Image = NewSparkle;
                Visible = ProcessChainNewVisible;

                trigger OnAction()
                var
                    ProcessChainFacade: Codeunit "Process Chain Facade";
                begin
                    ProcessChainFacade.CreateProcessChain(Rec, true, true, true);
                end;
            }

            action(BETFNProcessChain2)
            {
                ApplicationArea = All;
                Caption = 'Process Chain';
                ToolTip = 'Process Chain';
                Image = Approve;
                Visible = ProcessChainVisible;
                trigger OnAction()
                var
                    ProcessChainFacade: Codeunit "Process Chain Facade";
                begin
                    ProcessChainFacade.OpenProcessChainList(Rec);
                end;

            }
        }
        addafter("BETFNExtDocs_Promoted")
        {
            actionref(BETFNProcessChainNew_Promoted; BETFNProcessChainNew2)
            {
            }
            actionref(BETFNProcessChain_Promoted; BETFNProcessChain2)
            {
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        SetActionsVisibleProcessChain(Rec);
    end;

    local procedure SetActionsVisibleProcessChain(Item: Record Item)
    var
        ProcessChainSetup: Record "Process Chain Setup";
        ProcessChainFacade: Codeunit "Process Chain Facade";
    begin
        if not ProcessChainSetup.Get() then
            exit;
        ProcessChainNewVisible := not ProcessChainFacade.ProcessChainExist(Item);
        ProcessChainVisible := ProcessChainFacade.ProcessChainExist(Item);
    end;

    var
        ProcessChainNewVisible: Boolean;
        ProcessChainVisible: Boolean;

}
