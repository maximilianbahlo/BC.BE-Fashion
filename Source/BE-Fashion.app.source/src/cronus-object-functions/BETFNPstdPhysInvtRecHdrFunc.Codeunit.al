/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138719 "BET FN PstdPhysInvtRecHdr Func"
{


    /// <summary>
    /// FindFirstAllowedRec_FN.
    /// </summary>
    /// <param name="PstdPhysInvtRecordHdr_PT">VAR Record "Pstd. Phys. Invt. Record Hdr".</param>
    /// <param name="Which_P">Text[1024].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindFirstAllowedRec_FN(var PstdPhysInvtRecordHdr_PT: Record "Pstd. Phys. Invt. Record Hdr"; Which_P: Text[1024]): Boolean
    var
        PostedPhysInvtRecHeader_LT: Record "Pstd. Phys. Invt. Record Hdr";
        WMSManagement_LC: Codeunit "WMS Management";
    begin
        // beterna CLI 31.07.19 aus TAB5881 "Pstd. Phys. Invt. Record Hdr"
        // copy from Whse. Shipment Header
        if PstdPhysInvtRecordHdr_PT.Find(Which_P) then begin
            PostedPhysInvtRecHeader_LT := PstdPhysInvtRecordHdr_PT;
            while true do begin
                if WMSManagement_LC.LocationIsAllowedToView(PstdPhysInvtRecordHdr_PT."Location Code") then
                    exit(true);

                if PstdPhysInvtRecordHdr_PT.Next(1) = 0 then begin
                    PstdPhysInvtRecordHdr_PT := PostedPhysInvtRecHeader_LT;
                    if PstdPhysInvtRecordHdr_PT.Find(Which_P) then
                        while true do begin
                            if WMSManagement_LC.LocationIsAllowedToView(PstdPhysInvtRecordHdr_PT."Location Code") then
                                exit(true);

                            if PstdPhysInvtRecordHdr_PT.Next(-1) = 0 then
                                exit(false);
                        end;
                end;
            end;
        end;
        exit(false);
    end;

    /// <summary>
    /// FindNextAllowedRec_FN.
    /// </summary>
    /// <param name="PstdPhysInvtRecordHdr_PT">VAR Record "Pstd. Phys. Invt. Record Hdr".</param>
    /// <param name="Steps_P">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure FindNextAllowedRec_FN(var PstdPhysInvtRecordHdr_PT: Record "Pstd. Phys. Invt. Record Hdr"; Steps_P: Integer): Integer
    var
        PostedPhysInvtRecHeader_LT: Record "Pstd. Phys. Invt. Record Hdr";
        WMSManagement_LC: Codeunit "WMS Management";
        NextSteps_L: Integer;
        RealSteps_L: Integer;
    begin
        // beterna CLI 31.07.19 aus TAB5881 "Pstd. Phys. Invt. Record Hdr"
        // copy from Whse. Shipment HEader
        RealSteps_L := 0;
        if Steps_P <> 0 then begin
            PostedPhysInvtRecHeader_LT := PstdPhysInvtRecordHdr_PT;
            repeat
                NextSteps_L := PstdPhysInvtRecordHdr_PT.Next(Steps_P / Abs(Steps_P));
                if WMSManagement_LC.LocationIsAllowedToView(PstdPhysInvtRecordHdr_PT."Location Code") then begin
                    RealSteps_L := RealSteps_L + NextSteps_L;
                    PostedPhysInvtRecHeader_LT := PstdPhysInvtRecordHdr_PT;
                end;
            until (NextSteps_L = 0) or (RealSteps_L = Steps_P);
            PstdPhysInvtRecordHdr_PT := PostedPhysInvtRecHeader_LT;
            if not PstdPhysInvtRecordHdr_PT.Find() then;
        end;
        exit(RealSteps_L);
    end;

    /// <summary>
    /// ErrorIfUserIsNotWhseEmployee_FN.
    /// </summary>
    procedure ErrorIfUserIsNotWhseEmployee_FN()
    var
        WhseEmployee_LT: Record "Warehouse Employee";
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
        IsHandled_L: Boolean;
        SetupUserAsWHSEmployeeErr: Label 'You must first set up user %1 as a warehouse employee.', Comment = '%1';
    begin
        // beterna CLI 31.07.19 aus TAB5881 "Pstd. Phys. Invt. Record Hdr"
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled_L);  // beterna CLI 31.07.19
        if IsHandled_L then
            exit;

        if UserId() <> '' then begin
            WhseEmployee_LT.SetRange("User ID", UserId());
            if WhseEmployee_LT.IsEmpty() then
                Error(SetupUserAsWHSEmployeeErr, UserId());
        end;
    end;
}

