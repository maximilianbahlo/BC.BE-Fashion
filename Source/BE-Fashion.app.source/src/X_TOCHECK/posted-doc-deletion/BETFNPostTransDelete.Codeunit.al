/// <summary>
/// [posted-doc-deletion]
/// Modules: 
/// </summary>
codeunit 5407598 "BET FN Post Trans Delete"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    var
        TransRcptDeletionErr: Label 'You cannot delete posted transfer receipt documents that are posted after %1. \\The date is defined by the Allow Trans. Rcpt. Del. Before field in the Fashion Setup window.', Comment = '%1 - Posting Date';
        TransShipDeletionErr: Label 'You cannot delete posted transfer shipment documents that are posted after %1. \\The date is defined by the Allow Trans. Ship. Del. Before field in the Fashion Setup window.', Comment = '%1 - Posting Date';

    procedure IsTransRcptDeletionAllowed(PostingDate: Date)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Allow Trans. Rcpt. Del. Before");
        if PostingDate >= FashionSetup."Allow Trans. Rcpt. Del. Before" then
            Error(TransRcptDeletionErr, FashionSetup."Allow Trans. Rcpt. Del. Before");
    end;

    procedure IsTransShipDeletionAllowed(PostingDate: Date)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Allow Trans. Ship. Del. Before");
        if PostingDate >= FashionSetup."Allow Trans. Ship. Del. Before" then
            Error(TransShipDeletionErr, FashionSetup."Allow Trans. Ship. Del. Before");
    end;
}
