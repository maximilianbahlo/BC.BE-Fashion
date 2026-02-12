/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138729 "BET FN Contact Functions"
{
    Access = Public;
    Permissions = tabledata "Contact" = rm;

    /// <summary>
    /// SetCustNoOnContact.
    /// </summary>
    /// <param name="Customer">VAR Record Customer.</param>
    /// <param name="Contact">Record Contact.</param>
    procedure SetCustNoOnContact(var Customer: Record Customer; Contact: Record Contact)
    var
        Contact2_LT: Record Contact;
    begin
        Contact2_LT.Get(Contact."No.");
        Contact2_LT."BET FN Customer Number" := Customer."No.";
        Contact2_LT.Modify();
    end;
}

