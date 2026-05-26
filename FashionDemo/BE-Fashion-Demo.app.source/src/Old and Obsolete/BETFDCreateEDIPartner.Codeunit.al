#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594454 "BET FD Create EDI Partner"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateEDIPartners();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo EDI partners
    /// </summary>
    /// <param name="BETFNEDIPartner"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    local procedure CreateEDIPartner(var BETFNEDIPartner: Record "BET FN EDI Partner"; Code: Code[10]; Description: Text[50])
    begin
        BETFNEDIPartner.Init();
        BETFNEDIPartner.Code := Code;
        BETFNEDIPartner.Description := Description;
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner."Process Type Enum IN ORDRSP" := BETFNEDIPartner."Process Type Enum IN ORDRSP"::Manual;
        BETFNEDIPartner."Process Type Enum IN DESADV" := BETFNEDIPartner."Process Type Enum IN DESADV"::Manual;
        BETFNEDIPartner."Process Type Enum IN INVOIC" := BETFNEDIPartner."Process Type Enum IN INVOIC"::Manual;
        BETFNEDIPartner.Validate(MessageSenderType, BETFNEDIPartner.MessageSenderType::"Own GLN");
        BETFNEDIPartner.Insert(true);
    end;

    /// <summary>
    /// Creates fashion EDI partners
    /// </summary>
    local procedure CreateEDIPartners()
    var
        BETFNEDIPartner: Record "BET FN EDI Partner";
    begin
        Clear(BETFNEDIPartner);
        CreateEDIPartner(BETFNEDIPartner, '001', '');
        Clear(BETFNEDIPartner);
        CreateEDIPartner(BETFNEDIPartner, 'BEDAV', 'BEDAV');
        Clear(BETFNEDIPartner);
        CreateEDIPartner(BETFNEDIPartner, 'BETERNA', 'BE-terna');
        Clear(BETFNEDIPartner);
        CreateEDIPartner(BETFNEDIPartner, 'MYTIKAS', 'MYTIKAS');
        Clear(BETFNEDIPartner);
        CreateEDIPartner(BETFNEDIPartner, 'EPIC', 'EtherealEpic Fashion Co.');
    end;
}