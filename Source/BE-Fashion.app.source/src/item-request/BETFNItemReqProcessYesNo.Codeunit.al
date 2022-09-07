/// <summary>
/// Codeunit calls the codeunit that creates the transfer orders for an item request document.
/// [item-request]
/// Modules: 
/// </summary>
codeunit 5079297 "BET FN Item Req Process YesNo"
{
    TableNo = "BET FN Item Request Header";

    trigger OnRun()
    var
        ItemRequestHeader: Record "BET FN Item Request Header";
    begin

        if not Rec.Find() then
            Error(NothingToPostErr);

        ItemRequestHeader.Copy(Rec);
        ProcessItemRequest(ItemRequestHeader);
        Rec := ItemRequestHeader;
    end;

    var
        PostingQst: Label '&Create transfer orders';
        NothingToPostErr: Label 'There is nothing to process.';

    local procedure ProcessItemRequest(var ItemRequestHeader: Record "BET FN Item Request Header")
    begin
        if not ConfirmProcessing(ItemRequestHeader, 1) then
            exit;
    end;

    local procedure ConfirmProcessing(var ItemRequestHeader: Record "BET FN Item Request Header"; DefaultOption: Integer) Result: Boolean
    var
        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
        Selection: Integer;
    begin
        Selection := StrMenu(PostingQst, DefaultOption);
        case Selection of
            0:
                exit(false);
            1:
                BETFNItemRequestProcess.Run(ItemRequestHeader);
        end;

        exit(true);
    end;
}