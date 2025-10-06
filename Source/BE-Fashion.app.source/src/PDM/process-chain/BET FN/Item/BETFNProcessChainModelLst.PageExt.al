pageextension 5079286 "BET FN Process Chain Model Lst" extends "BET FN Model List"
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
                    ProcessChainItemFacade: Codeunit "Process Chain Item Facade";
                begin
                    ProcessChainItemFacade.CreateProcessChain(Rec, true, true, true);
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
                    ProcessChainItemFacade: Codeunit "Process Chain Item Facade";
                begin
                    ProcessChainItemFacade.OpenProcessChainList(Rec);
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
        BETFNProcessChainItemFacade: Codeunit "Process Chain Item Facade";
    begin
        ProcessChainNewVisible := not BETFNProcessChainItemFacade.ProcessChainExist(Item);
    end;

    var
        ProcessChainNewVisible: Boolean;
        ProcessChainVisible: Boolean;
}

