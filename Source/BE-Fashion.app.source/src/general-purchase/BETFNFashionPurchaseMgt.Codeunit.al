/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
codeunit 5407684 "BET FN Fashion Purchase Mgt"
{   
   internal procedure ShowOrCountVendorForAgencyOrFactory(ActionType1: Option Show1,Count1; Vendor: record Vendor) NoOfVendors: Integer;
    var
        AgenciesAssigned: record "BET FN Agencies Assigned";
        FactoriesAssigned: record "BET FN Factories Assigned";
        TempVendor: Record Vendor temporary;
        Vendor2: record Vendor;


    begin
        if Vendor."No." = '' then
            exit;
        case vendor."BET FN Vendor Type" of
            vendor."BET FN Vendor Type"::Agency:
                begin
                    AgenciesAssigned.Reset();
                    AgenciesAssigned.SetCurrentKey("Agency No.");
                    AgenciesAssigned.SetRange("Agency No.", vendor."No.");
                    if AgenciesAssigned.FindSet then
                        repeat
                            if Vendor2.get(AgenciesAssigned."Vendor No.") then begin
                                TempVendor := Vendor2;
                                TempVendor.Insert();
                            end;
                        until AgenciesAssigned.next = 0;
                    case ActionType1 of
                        actiontype1::Show1:
                            page.run(page::"BET FN Vendor of Agency Fact.", TempVendor);
                        ActionType1::Count1:
                            exit(TempVendor.count);
                    end;
                end;

        
            vendor."BET FN Vendor Type"::Factory:
                begin
                    FactoriesAssigned.Reset();
                    FactoriesAssigned.SetCurrentKey("Factory No.");
                    FactoriesAssigned.SetRange("Factory No.", Vendor."No.");
                    if FactoriesAssigned.FindSet then
                        repeat
                            if Vendor2.get(FactoriesAssigned."Vendor No.") then begin
                                TempVendor := Vendor2;
                                TempVendor.Insert();
                            end;

                        until FactoriesAssigned.next = 0;
                    case ActionType1 of
                        actiontype1::Show1:
                            page.run(page::"BET FN Vendor of Agency Fact.", TempVendor);
                        ActionType1::Count1:
                            exit(TempVendor.count);
                    end;
                end
            else
                exit;
        end;

    end;
}
   
