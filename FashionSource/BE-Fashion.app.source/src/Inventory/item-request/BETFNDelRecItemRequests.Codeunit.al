/// <summary>
/// Delete fully received item requests.
/// Modules: 
/// </summary>
codeunit 5079303 "BET FN Del Rec Item Requests"
{
    Access = Public;
    Permissions = tabledata "BET FN Item Request Header" = rd,
                      tabledata "BET FN Item Request Line" = r;

    trigger OnRun()
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
        deleteDocument: Boolean;
    begin
        BETFNItemRequestHeader.Reset();
        BETFNItemRequestHeader.SetRange("Contact informed", true);
        if BETFNItemRequestHeader.FindSet(true) then
            repeat
                BETFNItemRequestLine.Reset();
                BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
                deleteDocument := true;

                if BETFNItemRequestLine.FindSet(true) then
                    repeat
                        if not (BETFNItemRequestLine."Outstanding Quantity" = 0) and not
                            (BETFNItemRequestLine.Quantity = BETFNItemRequestLine."Quantity Received" + BETFNItemRequestLine."Canceled Quantity") then
                            deleteDocument := false;
                    until BETFNItemRequestLine.Next() = 0;

                if deleteDocument then begin
                    BETFNItemRequestMgt.ArchiveItemRequestDocument(BETFNItemRequestHeader);
                    BETFNItemRequestHeader.Delete(true);
                    Commit(); // persist the archive and delete before processing the next request document
                end
            until BETFNItemRequestHeader.Next() = 0;
    end;
}