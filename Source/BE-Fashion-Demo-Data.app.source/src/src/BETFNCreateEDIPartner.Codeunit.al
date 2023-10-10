codeunit 50514 "BET FN Create EDI Partner"
{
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
        BETFNEDIPartner."Process Type IN PRICAT" := BETFNEDIPartner."Process Type IN PRICAT"::Manual;
        BETFNEDIPartner."Process Type IN ORDRSP" := BETFNEDIPartner."Process Type IN ORDRSP"::Manual;
        BETFNEDIPartner."Process Type IN DESADV" := BETFNEDIPartner."Process Type IN DESADV"::Manual;
        BETFNEDIPartner."Process Type IN INVOIC" := BETFNEDIPartner."Process Type IN INVOIC"::Manual;
        BETFNEDIPartner.Validate("Message Sender Type", BETFNEDIPartner."Message Sender Type"::"Own GLN");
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
        CreateEDIPartner(BETFNEDIPartner, 'KARSTADT', 'Karstadt');
        Clear(BETFNEDIPartner);
        CreateEDIPartner(BETFNEDIPartner, 'OLYMP', 'Olymp');
        Clear(BETFNEDIPartner);
        CreateEDIPartner(BETFNEDIPartner, 'PEEK&KLOPP', 'Peek & Kloppenburg IN SLSRPT');
    end;
}