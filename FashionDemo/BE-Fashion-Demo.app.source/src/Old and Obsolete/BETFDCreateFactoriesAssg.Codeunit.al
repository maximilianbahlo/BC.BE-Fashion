#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594455 "BET FD Create Factories Assg"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateFactoriesAssigned();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo factories assigned
    /// </summary>
    /// <param name="BETFNFactoriesAssigned"></param>
    /// <param name="Vendor No."></param>
    /// <param name="Factory No."></param>
    /// <param name="Default"></param>
    /// <param name="Certified"></param>
    local procedure CreateFactoriesAssigned(var BETFNFactoriesAssigned: Record "BET FN Factories Assigned"; VendorNo: Code[20]; FactoryNo: Code[20];
     Default: Boolean; Certified: Boolean)
    begin
        BETFNFactoriesAssigned.Init();
        BETFNFactoriesAssigned."Vendor No." := VendorNo;
        BETFNFactoriesAssigned.Validate("Factory No.", FactoryNo);
        BETFNFactoriesAssigned.Default := Default;
        BETFNFactoriesAssigned.Certified := Certified;
        // BETFNFactoriesAssigned.Insert(True);
    end;

    /// <summary>
    /// Creates fashion factories assigned
    /// </summary>
    local procedure CreateFactoriesAssigned()
    var
        BETFNFactoriesAssigned: Record "BET FN Factories Assigned";
    begin
        Clear(BETFNFactoriesAssigned);
        CreateFactoriesAssigned(BETFNFactoriesAssigned, '81253', '70313', true, true);
        Clear(BETFNFactoriesAssigned);
        CreateFactoriesAssigned(BETFNFactoriesAssigned, '81301', '70313', true, true);
        Clear(BETFNFactoriesAssigned);
        CreateFactoriesAssigned(BETFNFactoriesAssigned, '81307', '70313', true, true);
    end;
}