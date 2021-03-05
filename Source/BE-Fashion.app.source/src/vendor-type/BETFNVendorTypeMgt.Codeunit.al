/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
codeunit 5407718 "BET FN Vendor Type Mgt"
{
    // beterna FD 09.03.17  - #867 New object
    // beterna FD 10.03.17  - temporary
    // beterna FD 23.05.17  - Umstellung auf extended Tabellen
    // beterna DAN 16.10.17 - Absicherung, wenn Validate Vendor vor Insert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckIfChangeOfVendorTypeIsAllowed(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    var
        AgenciesAssigned_LT: Record "BET FN Agencies Assigned";
        FactoriesAssigned_LT: Record "BET FN Factories Assigned";
        CannotBeChangedErr: Label '%1 cannot be changed. Found at least one relating entry in table %2.', Comment = '%1 %2';
    begin
        //Aufruf über CU 5407810 T_23_Vendor_EH
        if Rec.IsTemporary() then
            exit;

        if (Rec."BET FN Vendor Type" <> xRec."BET FN Vendor Type") and
               (xRec."BET FN Vendor Type" <> xRec."BET FN Vendor Type"::Vendor)
            then begin
            case xRec."BET FN Vendor Type" of
                xRec."BET FN Vendor Type"::Agency:
                    begin
                        AgenciesAssigned_LT.Reset();
                        AgenciesAssigned_LT.SetCurrentKey("Agency No.");
                        AgenciesAssigned_LT.SetRange("Agency No.", Rec."No.");
                        if not AgenciesAssigned_LT.IsEmpty() then
                            Error(CannotBeChangedErr, Rec.FieldCaption(Rec."BET FN Vendor Type"), AgenciesAssigned_LT.TableCaption());
                    end;
                xRec."BET FN Vendor Type"::Factory:
                    begin
                        FactoriesAssigned_LT.Reset();
                        FactoriesAssigned_LT.SetCurrentKey("Factory No.");
                        FactoriesAssigned_LT.SetRange("Factory No.", Rec."No.");
                        if not FactoriesAssigned_LT.IsEmpty() then
                            Error(CannotBeChangedErr, Rec.FieldCaption(Rec."BET FN Vendor Type"), FactoriesAssigned_LT.TableCaption());
                    end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetFactoryCertified(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    var
        FactoriesAssigned_LT: Record "BET FN Factories Assigned";
        OnlyFactoryVendorsCanBeCertifiedErr: Label 'Only vendors of type factory can be certified.';
    begin
        //Aufruf über CU 5407810 T_23_Vendor_EH
        if Rec.IsTemporary() then
            exit;

        if Rec."BET FN Factory Certified" and
            (Rec."BET FN Factory Certified" <> xRec."BET FN Factory Certified") and
            (CurrFieldNo = Rec.FieldNo(Rec."BET FN Factory Certified"))
        then
            if Rec."BET FN Vendor Type" <> Rec."BET FN Vendor Type"::Factory then
                Error(OnlyFactoryVendorsCanBeCertifiedErr);

        FactoriesAssigned_LT.Reset();
        FactoriesAssigned_LT.SetCurrentKey("Factory No.");
        FactoriesAssigned_LT.SetRange("Factory No.", Rec."No.");
        if not FactoriesAssigned_LT.IsEmpty() then
            FactoriesAssigned_LT.ModifyAll(Certified, Rec."BET FN Factory Certified");

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateBuyFromVendor(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        if Rec."Document Type" <> Rec."Document Type"::Order then
            exit;

        if xRec."Buy-from Vendor No." <> Rec."Buy-from Vendor No." then begin
            Rec.Validate(Rec."BET FN Agency No", '');
            Rec.Validate(Rec."BET FN Factory No", '');
        end;

        Rec.Validate(Rec."BET FN Agency No", GetDefaultAgencyByVendorNo(Rec."Buy-from Vendor No."));
        Rec.Validate(Rec."BET FN Factory No", GetDefaultFactoryByVendorNo(Rec."Buy-from Vendor No."));

    end;

    [Scope('OnPrem')]
    procedure GetAgencyFieldsFromVendor(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        Vendor_LT: Record Vendor;
        PurchHeader_LT: Record "Purchase Header";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        if Rec."BET FN Agency No" <> xRec."BET FN Agency No" then
            Rec.TestStatusOpen();

        PurchHeader_LT.LockTable();
        if PurchHeader_LT.Get(Rec."Document Type", Rec."No.") then begin
            //beterna DAN 16.10.17 IF
            if Vendor_LT.Get(Rec."BET FN Agency No") then begin
                Vendor_LT.TestField("BET FN Vendor Type", Vendor_LT."BET FN Vendor Type"::Agency);

                PurchHeader_LT."BET FN Agency Name" := Vendor_LT.Name;
                PurchHeader_LT."BET FN Agency Name 2" := Vendor_LT."Name 2";
                PurchHeader_LT."BET FN Agency Address" := Vendor_LT.Address;
                PurchHeader_LT."BET FN Agency Address 2" := Vendor_LT."Address 2";
                PurchHeader_LT."BET FN Agency City" := Vendor_LT.City;
                PurchHeader_LT."BET FN Agency Posting Code" := Vendor_LT."Post Code";
                PurchHeader_LT."BET FN Agency County" := Vendor_LT.County;
                PurchHeader_LT."BET FN Agency Country Rgn Code" := Vendor_LT."Country/Region Code";
            end else begin
                PurchHeader_LT."BET FN Agency Name" := '';
                PurchHeader_LT."BET FN Agency Name 2" := '';
                PurchHeader_LT."BET FN Agency Address" := '';
                PurchHeader_LT."BET FN Agency Address 2" := '';
                PurchHeader_LT."BET FN Agency City" := '';
                PurchHeader_LT."BET FN Agency Posting Code" := '';
                PurchHeader_LT."BET FN Agency County" := '';
                PurchHeader_LT."BET FN Agency Country Rgn Code" := '';
            end;

            PurchHeader_LT.Modify();
        end;                                                           //beterna DAN 16.10.17 Ende IF
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAgencyCity(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PostCode_LT: Record "Post Code";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        PostCode_LT.ValidateCity(Rec."BET FN Agency City", Rec."BET FN Agency Posting Code", Rec."BET FN Agency County", Rec."BET FN Agency Country Rgn Code", (CurrFieldNo <> 0) and GuiAllowed());
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAgencyPostCode(Rec: Record "Purchase Header"; xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PostCode_LT: Record "Post Code";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        PostCode_LT.ValidatePostCode(Rec."BET FN Agency City", Rec."BET FN Agency Posting Code", Rec."BET FN Agency County", Rec."BET FN Agency Country Rgn Code", (CurrFieldNo <> 0) and GuiAllowed());
    end;

    [Scope('OnPrem')]
    procedure GetFactoryFieldsFromVendor(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        Vendor_LT: Record Vendor;
        PurchHeader_LT: Record "Purchase Header";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        if Rec."BET FN Factory No" <> xRec."BET FN Factory No" then
            Rec.TestStatusOpen();

        PurchHeader_LT.LockTable();
        if PurchHeader_LT.Get(Rec."Document Type", Rec."No.") then begin
            //beterna DAN 16.10.17 IF
            if Vendor_LT.Get(Rec."BET FN Factory No") then begin
                Vendor_LT.TestField("BET FN Vendor Type", Vendor_LT."BET FN Vendor Type"::Factory);

                PurchHeader_LT."BET FN Factory Name" := Vendor_LT.Name;
            end else
                PurchHeader_LT."BET FN Factory Name" := '';

            PurchHeader_LT.Modify();
        end;                                                                    //beterna DAN 16.10.17 Ende IF
    end;

    local procedure GetDefaultAgencyByVendorNo(BuyFromVendorNo_P: Code[20]): Code[20]
    var
        AgenciesAssigned_LT: Record "BET FN Agencies Assigned";
    begin
        AgenciesAssigned_LT.Reset();
        AgenciesAssigned_LT.SetRange("Vendor No.", BuyFromVendorNo_P);
        AgenciesAssigned_LT.SetRange(Default, true);
        if AgenciesAssigned_LT.IsEmpty() then
            AgenciesAssigned_LT.SetRange(Default);
        if AgenciesAssigned_LT.FindFirst() then
            exit(AgenciesAssigned_LT."Agency No.");
    end;

    local procedure GetDefaultFactoryByVendorNo(BuyFromVendorNo_P: Code[20]): Code[20]
    var
        FactoriesAssigned_LT: Record "BET FN Factories Assigned";
    begin
        FactoriesAssigned_LT.Reset();
        FactoriesAssigned_LT.SetRange("Vendor No.", BuyFromVendorNo_P);
        FactoriesAssigned_LT.SetRange(Default, true);
        if FactoriesAssigned_LT.IsEmpty() then
            FactoriesAssigned_LT.SetRange(Default);
        if FactoriesAssigned_LT.FindFirst() then
            exit(FactoriesAssigned_LT."Factory No.");
    end;
}

