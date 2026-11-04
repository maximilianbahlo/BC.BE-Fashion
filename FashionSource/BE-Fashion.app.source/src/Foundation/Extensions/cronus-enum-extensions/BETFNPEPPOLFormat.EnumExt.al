namespace BeTerna.Fashion.Foundation;

using Microsoft.Peppol;

enumextension 5407777 "BET FN PEPPOL Format" extends "PEPPOL 3.0 Format"
{
    value(5407777; "BET FN PEPPOL Sales")
    {
        Caption = 'BE-terna Fashion - Sales';
        Implementation = "PEPPOL Line Info Provider" = "Peppol Mgt. Functions",
                         "PEPPOL30 Validation" = "PEPPOL30 Sales Validation",
                         "PEPPOL Posted Document Iterator" = "PEPPOL30 Sales Iterator";
    }
    value(5407778; "BET FN PEPPOL Service")
    {
        Caption = 'BE-terna Fashion - Service';
        Implementation = "PEPPOL Line Info Provider" = "Peppol Mgt. Functions",
                         "PEPPOL30 Validation" = "PEPPOL30 Service Validation",
                         "PEPPOL Posted Document Iterator" = "PEPPOL30 Services Iterator";
    }
}
