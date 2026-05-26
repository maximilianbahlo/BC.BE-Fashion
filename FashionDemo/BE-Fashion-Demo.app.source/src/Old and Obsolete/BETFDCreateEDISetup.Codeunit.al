#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594491 "BET FD Create EDI Setup"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    var
        BETFNINEDIMessageSetup: Record "BET FN IN EDI Message Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.EnableEDIMasterDataCreation();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();
        BETFNHelpersSetup.SetBTEEDIMessageNames();
        BETFNINEDIMessageSetup.InsertEDIINInterfaceImplementations();
        SetEDICurrency();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"Existing Price List");
        EnableEDIDocumentProcessing();
    end;

    /// <summary>
    /// Enables EDI Document Processing
    /// </summary>
    local procedure EnableEDIDocumentProcessing()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."Process IN PRICAT" := true;
        BETFNEDISetup."Process IN ORDRSP" := true;
        BETFNEDISetup."Process IN DESADV" := true;
        BETFNEDISetup."Process IN ORDERS" := true;
        BETFNEDISetup."Process IN SLSRPT" := true;
        BETFNEDISetup."Process IN INVRPT" := true;
        BETFNEDISetup.Modify();
    end;

    /// <summary>
    /// Sets EDI Currency
    /// </summary>
    local procedure SetEDICurrency()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."LCY Code ISO" := 'EUR';
        BETFNEDISetup.Modify();
    end;

    /// <summary>
    /// Sets price list options
    /// </summary>
    /// <param name="NewValue"></param>
    local procedure SetPriceListOption(NewValue: Enum "BET FN Item Creation Pr Lt Typ")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."Sales Price List Type" := NewValue;
        BETFNEDISetup."Purchase Price List Type" := NewValue;
        BETFNEDISetup.Modify();
    end;
}