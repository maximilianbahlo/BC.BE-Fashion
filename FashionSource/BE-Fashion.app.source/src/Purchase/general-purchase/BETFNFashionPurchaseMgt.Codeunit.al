/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
codeunit 5407684 "BET FN Fashion Purchase Mgt"
{   
    Access = Public;
    Permissions = tabledata "BET FN Agencies Assigned" = r,
                      tabledata "BET FN Factories Assigned" = r,
                      tabledata "Vendor" = r;

   internal procedure ShowOrCountVendorForAgencyOrFactory(ActionType1: Option Show1,Count1; Vendor: Record Vendor) NoOfVendors: Integer;
    var
        BETFNAgenciesAssigned: Record "BET FN Agencies Assigned";
        BETFNFactoriesAssigned: Record "BET FN Factories Assigned";
        TempVendor: Record Vendor temporary;
        Vendor2: Record Vendor;


    begin
        if Vendor."No." = '' then
            exit;
        case Vendor."BET FN Vendor Type" of
            Vendor."BET FN Vendor Type"::Agency:
                begin
                    BETFNAgenciesAssigned.Reset();
                    BETFNAgenciesAssigned.SetCurrentKey("Agency No.");
                    BETFNAgenciesAssigned.SetRange("Agency No.", Vendor."No.");
                    if BETFNAgenciesAssigned.FindSet() then
                        repeat
                            if Vendor2.Get(BETFNAgenciesAssigned."Vendor No.") then begin
                                TempVendor := Vendor2;
                                TempVendor.Insert(false);
                            end;
                        until BETFNAgenciesAssigned.Next() = 0;
                    case ActionType1 of
                        ActionType1::Show1:
                            Page.Run(Page::"BET FN Vendor of Agency Fact.", TempVendor);
                        ActionType1::Count1:
                            exit(TempVendor.Count);
                    end;
                end;

        
            Vendor."BET FN Vendor Type"::Factory:
                begin
                    BETFNFactoriesAssigned.Reset();
                    BETFNFactoriesAssigned.SetCurrentKey("Factory No.");
                    BETFNFactoriesAssigned.SetRange("Factory No.", Vendor."No.");
                    if BETFNFactoriesAssigned.FindSet(false) then
                        repeat
                            if Vendor2.Get(BETFNFactoriesAssigned."Vendor No.") then begin
                                TempVendor := Vendor2;
                                TempVendor.Insert(false);
                            end;

                        until BETFNFactoriesAssigned.Next() = 0;
                    case ActionType1 of
                        ActionType1::Show1:
                            Page.Run(Page::"BET FN Vendor of Agency Fact.", TempVendor);
                        ActionType1::Count1:
                            exit(TempVendor.Count);
                    end;
                end
            else
                exit;
        end;

    end;
}
   
