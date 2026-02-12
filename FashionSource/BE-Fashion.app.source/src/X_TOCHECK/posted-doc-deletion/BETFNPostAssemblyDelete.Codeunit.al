/// <summary>
/// [posted-doc-deletion]
/// Modules: 
/// </summary>
codeunit 5079211 "BET FN Post Assembly Delete"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    var
        AssemblyDeletionErr: Label 'You cannot delete posted assembly documents that are posted after %1. \\The date is defined by the Allow Assembly Del. Before field in the Fashion Setup window.', Comment = '%1 - Posting Date';

    procedure IsDocumentDeletionAllowed(PostingDate: Date)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Allow Assembly Del. Before");
        if PostingDate >= FashionSetup."Allow Assembly Del. Before" then
            Error(AssemblyDeletionErr, FashionSetup."Allow Assembly Del. Before");
    end;
}
