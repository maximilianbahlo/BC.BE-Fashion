/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5138724 "BET FN Phys Invt Ord Hdr Func"
{
    procedure FindFirstAllowedRec_FN(var PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header"; Which_P: Text[1024]): Boolean
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        WMSManagement_LC: Codeunit "WMS Management";
    begin
        // beterna CLI 01.08.19 aus TAB5875 Phys. Invt. Order Header
        // copy from Whse. Shipment Header
        if PhysInvtOrderHeader_PT.Find(Which_P) then begin
            PhysInventoryOrderHeader_LT := PhysInvtOrderHeader_PT;
            while true do begin
                if WMSManagement_LC.LocationIsAllowedToView(PhysInvtOrderHeader_PT."Location Code") then
                    exit(true);

                if PhysInvtOrderHeader_PT.Next(1) = 0 then begin
                    PhysInvtOrderHeader_PT := PhysInventoryOrderHeader_LT;
                    if PhysInvtOrderHeader_PT.Find(Which_P) then
                        while true do begin
                            if WMSManagement_LC.LocationIsAllowedToView(PhysInvtOrderHeader_PT."Location Code") then
                                exit(true);

                            if PhysInvtOrderHeader_PT.Next(-1) = 0 then
                                exit(false);
                        end;
                end;
            end;
        end;
        exit(false);
    end;

    procedure FindNextAllowedRec_FN(var PhysInvtOrderHeader_PT: Record "Phys. Invt. Order Header"; Steps_P: Integer): Integer
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        WMSManagement_LC: Codeunit "WMS Management";
        NextSteps_L: Integer;
        RealSteps_L: Integer;
    begin
        // beterna CLI 01.08.19 aus TAB5875 Phys. Invt. Order Header
        // copy from Whse. Shipment Header
        RealSteps_L := 0;
        if Steps_P <> 0 then begin
            PhysInventoryOrderHeader_LT := PhysInvtOrderHeader_PT;
            repeat
                NextSteps_L := PhysInvtOrderHeader_PT.Next(Steps_P / Abs(Steps_P));
                if WMSManagement_LC.LocationIsAllowedToView(PhysInvtOrderHeader_PT."Location Code") then begin
                    RealSteps_L := RealSteps_L + NextSteps_L;
                    PhysInventoryOrderHeader_LT := PhysInvtOrderHeader_PT;
                end;
            until (NextSteps_L = 0) or (RealSteps_L = Steps_P);
            PhysInvtOrderHeader_PT := PhysInventoryOrderHeader_LT;
            if not PhysInvtOrderHeader_PT.Find() then;
        end;
        exit(RealSteps_L);
    end;

    procedure ErrorIfUserIsNotWhseEmployee_FN()
    var
        WhseEmployee_LT: Record "Warehouse Employee";
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
        IsHandled_L: Boolean;
        SetupUserAsWHSEmployeeErr: Label 'You must first set up user %1 as a warehouse employee.', Comment = '%1';
    begin
        // beterna CLI 01.08.19 aus TAB5875 Phys. Invt. Order Header
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled_L);
        if IsHandled_L then
            exit;
        if UserId() <> '' then begin
            WhseEmployee_LT.SetRange("User ID", UserId());
            if WhseEmployee_LT.IsEmpty() then
                Error(SetupUserAsWHSEmployeeErr, UserId());
        end;
    end;

    procedure FillGenBusPostingGroup(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        BETFNFashionSetup.Get();
        if Location.Get(PhysInvtOrderHeader."Location Code") and Location."BET FN Shadow Location" then begin
            if BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp" = '' then
                Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Pos.Adj.Shadow Inv.PostingGrp"), BETFNFashionSetup.TableCaption());
            if PhysInvtOrderHeader."Gen. Bus. Posting Group" <> BETFNFashionSetup."Pos.Adj.Shadow Posting Group" then
                PhysInvtOrderHeader."Gen. Bus. Posting Group" := BETFNFashionSetup."Pos.Adj.Shadow Posting Group";
        end else
            if BETFNFashionSetup."Gen. Bus. Posting Gr. P. Inv." <> '' then
                PhysInvtOrderHeader."Gen. Bus. Posting Group" := BETFNFashionSetup."Gen. Bus. Posting Gr. P. Inv.";
    end;
}

