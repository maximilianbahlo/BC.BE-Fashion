/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138729 "Contact Functions"
{
    // beterna CLI 05.08.19 Objekt angelegt

    trigger OnRun()
    begin
    end;

    procedure SetCustNoOnContact(var Customer: Record Customer; Contact: Record Contact)
    var
        Contact2_LT: Record Contact;
    begin
        Contact2_LT.Get(Contact."No.");
        Contact2_LT."Customer No." := Customer."No.";
        Contact2_LT.Modify();
    end;
}

