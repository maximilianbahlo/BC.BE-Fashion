/// <summary>
/// [posted-doc-deletion]
/// Modules: 
/// </summary>
codeunit 5079214 "BET FN Post Whse Delete"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    var
        DocumentDeletionErr: Label 'You cannot delete posted warehouse shipment documents that are posted after %1. \\The date is defined by the Allow Whse. Ship. Del. Before field in the Fashion Setup window.', Comment = '%1 - Posting Date';
        WhseRcptDeletionErr: Label 'You cannot delete posted warehouse receipt documents that are posted after %1. \\The date is defined by the Allow Whse. Rcpt. Del. Before field in the Fashion Setup window.', Comment = '%1 - Posting Date';

    procedure IsDocumentDeletionAllowed(PostingDate: Date)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Allow Whse. Ship. Del. Before");
        if PostingDate >= FashionSetup."Allow Whse. Ship. Del. Before" then
            Error(DocumentDeletionErr, FashionSetup."Allow Whse. Ship. Del. Before");
    end;

    procedure IsWhseRcptDeletionAllowed(PostingDate: Date)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Allow Whse. Rcpt. Del. Before");
        if PostingDate >= FashionSetup."Allow Whse. Rcpt. Del. Before" then
            Error(WhseRcptDeletionErr, FashionSetup."Allow Whse. Rcpt. Del. Before");
    end;
}
