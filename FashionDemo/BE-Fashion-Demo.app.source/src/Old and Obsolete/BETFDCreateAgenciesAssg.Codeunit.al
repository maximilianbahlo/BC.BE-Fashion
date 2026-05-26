#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247

codeunit 5594439 "BET FD Create Agencies Assg"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';

    trigger OnRun()
    begin
        CreateAgenciesAssigned();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo agencies assigned
    /// </summary>
    /// <param name="BETFNAgenciesAssigned"></param>
    /// <param name="VendorNo"></param>
    /// <param name="AgencyNo"></param>
    /// <param name="Default"></param>
    local procedure CreateAgenciesAssigned(var BETFNAgenciesAssigned: Record "BET FN Agencies Assigned"; VendorNo: Code[20]; AgencyNo: Code[20]; Default: Boolean)
    begin
        BETFNAgenciesAssigned.Init();
        BETFNAgenciesAssigned."Vendor No." := VendorNo;
        BETFNAgenciesAssigned."Agency No." := AgencyNo;
        BETFNAgenciesAssigned.Default := Default;
        // BETFNAgenciesAssigned.Insert(True);
    end;

    /// <summary>
    /// Creates fashion agencies assigned
    /// </summary>
    local procedure CreateAgenciesAssigned()
    var
        BETFNAgenciesAssigned: Record "BET FN Agencies Assigned";
    begin
        Clear(BETFNAgenciesAssigned);
        CreateAgenciesAssigned(BETFNAgenciesAssigned, '81253', '70310', true);
        Clear(BETFNAgenciesAssigned);
        CreateAgenciesAssigned(BETFNAgenciesAssigned, '81275', '70311', true);
        Clear(BETFNAgenciesAssigned);
        CreateAgenciesAssigned(BETFNAgenciesAssigned, '81301', '70311', true);
        Clear(BETFNAgenciesAssigned);
        CreateAgenciesAssigned(BETFNAgenciesAssigned, '81301', '70312', false);
        Clear(BETFNAgenciesAssigned);
        CreateAgenciesAssigned(BETFNAgenciesAssigned, '81307', '70310', true);
        Clear(BETFNAgenciesAssigned);
        CreateAgenciesAssigned(BETFNAgenciesAssigned, '81307', '70311', false);
    end;
}