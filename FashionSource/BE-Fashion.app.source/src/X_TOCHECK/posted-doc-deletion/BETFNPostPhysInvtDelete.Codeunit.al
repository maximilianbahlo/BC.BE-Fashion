/// <summary>
/// [posted-doc-deletion]
/// Modules: 
/// </summary>
codeunit 5079209 "BET FN Post Phys Invt Delete"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    var
        PhysInvtDeletionErr: Label 'You cannot delete posted physical inventory documents that are posted after %1. \\The date is defined by the Allow Phys. Invt. Del. Before field in the Fashion Setup window.', Comment = '%1 - Posting Date';
        PhysInvtModificationErr: Label 'You cannot modify posted physical inventory documents that are posted after %1. \\The date is defined by the Allow Phys. Invt. Mod. Before field in the Fashion Setup window.', Comment = '%1 - Posting Date';

    procedure IsDocumentDeletionAllowed(PostingDate: Date)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Allow Phys. Invt. Del. Before");
        if PostingDate >= FashionSetup."Allow Phys. Invt. Del. Before" then
            Error(PhysInvtDeletionErr, FashionSetup."Allow Phys. Invt. Del. Before");
    end;

    procedure IsDocumentModificationAllowed(PostingDate: Date)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Allow Phys. Invt. Mod. Before");
        if PostingDate >= FashionSetup."Allow Phys. Invt. Mod. Before" then
            Error(PhysInvtModificationErr, FashionSetup."Allow Phys. Invt. Mod. Before");
    end;
}
