/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
codeunit 5407718 "BET FN Vendor Type Mgt"
{
    // FD  09.03.2017 - #867 New object.
    // FD  10.03.2017 - temporary.
    // FD  23.05.2017 - Umstellung auf extended Tabellen.
    // DAN 16.10.2017 - Absicherung, wenn Validate Vendor vor Insert.
    // SKe 01.09.2021 - #14891 refactoring vendor type.

    trigger OnRun()
    begin
    end;

    procedure CheckIfChangeOfVendorTypeIsAllowed(var Vendor: Record Vendor; var xVendor: Record Vendor)
    var
        BETFNAgenciesAssigned: Record "BET FN Agencies Assigned";
        BETFNFactoriesAssigned: Record "BET FN Factories Assigned";
        CannotBeChangedErr: Label '%1 cannot be changed. Found at least one relating entry in table %2.', Comment = '%1 %2';
    begin
        if Vendor.IsTemporary() then
            exit;

        if (Vendor."BET FN Vendor Type" <> xVendor."BET FN Vendor Type") and
               (xVendor."BET FN Vendor Type" <> xVendor."BET FN Vendor Type"::Vendor)
            then begin
            case xVendor."BET FN Vendor Type" of
                xVendor."BET FN Vendor Type"::Agency:
                    begin
                        BETFNAgenciesAssigned.Reset();
                        BETFNAgenciesAssigned.SetRange("Agency No.", xVendor."No.");
                        if not BETFNAgenciesAssigned.IsEmpty() then
                            Error(CannotBeChangedErr, xVendor.FieldCaption(xVendor."BET FN Vendor Type"), BETFNAgenciesAssigned.TableCaption());
                    end;
                xVendor."BET FN Vendor Type"::Factory:
                    begin
                        BETFNFactoriesAssigned.Reset();
                        BETFNFactoriesAssigned.SetRange("Factory No.", xVendor."No.");
                        if not BETFNFactoriesAssigned.IsEmpty() then
                            Error(CannotBeChangedErr, xVendor.FieldCaption(xVendor."BET FN Vendor Type"), BETFNFactoriesAssigned.TableCaption());
                    end;
            end;
        end;
    end;

    procedure GetAgencyFieldsFromVendor(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header")
    var
        Vendor: Record Vendor;
    begin
        if PurchaseHeader.IsTemporary() then
            exit;

        if PurchaseHeader."BET FN Agency No" <> xPurchaseHeader."BET FN Agency No" then begin
            PurchaseHeader.TestStatusOpen();

            if (PurchaseHeader."BET FN Agency No" = '') then begin
                ClearAgencyFieldsOnPurchaseHeader(PurchaseHeader);
            end else begin
                Vendor.Get(PurchaseHeader."BET FN Agency No");
                Vendor.TestField("BET FN Vendor Type", Vendor."BET FN Vendor Type"::Agency);
                FillAgencyFieldsOnPurchaseHeader(PurchaseHeader, Vendor);
            end;
        end;
    end;

    procedure GetFactoryFieldsFromVendor(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header")
    var
        Vendor: Record Vendor;
    begin
        if PurchaseHeader.IsTemporary() then
            exit;

        if PurchaseHeader."BET FN Factory No" <> xPurchaseHeader."BET FN Factory No" then begin
            PurchaseHeader.TestStatusOpen();

            if (PurchaseHeader."BET FN Factory No" = '') then begin
                ClearFactoryFieldsOnPurchaseHeader(PurchaseHeader);
            end else begin
                Vendor.Get(PurchaseHeader."BET FN Factory No");
                Vendor.TestField("BET FN Vendor Type", Vendor."BET FN Vendor Type"::Factory);
                FillFactoryFieldsOnPurchaseHeader(PurchaseHeader, Vendor);
            end;
        end;
    end;

    procedure OnAfterValidateAgencyCity(var PurchaseHeader: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PostCode: Record "Post Code";
    begin
        if PurchaseHeader.IsTemporary() then
            exit;

        PostCode.ValidateCity(PurchaseHeader."BET FN Agency City", PurchaseHeader."BET FN Agency Posting Code", PurchaseHeader."BET FN Agency County", PurchaseHeader."BET FN Agency Country Rgn Code", (CurrFieldNo <> 0) and GuiAllowed());
    end;

    procedure OnAfterValidateAgencyPostCode(PurchaseHeader: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PostCode: Record "Post Code";
    begin
        if PurchaseHeader.IsTemporary() then
            exit;

        PostCode.ValidatePostCode(PurchaseHeader."BET FN Agency City", PurchaseHeader."BET FN Agency Posting Code", PurchaseHeader."BET FN Agency County", PurchaseHeader."BET FN Agency Country Rgn Code", (CurrFieldNo <> 0) and GuiAllowed());
    end;

    procedure GetDefaultAgencyAndFactory(var PurchaseHeader: Record "Purchase Header"; var xPurchaseHeader: Record "Purchase Header")
    begin
        if PurchaseHeader.IsTemporary() then
            exit;

        if PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Order then
            exit;

        if xPurchaseHeader."Buy-from Vendor No." <> PurchaseHeader."Buy-from Vendor No." then begin
            PurchaseHeader.Validate("BET FN Agency No", '');
            PurchaseHeader.Validate("BET FN Factory No", '');
        end;

        PurchaseHeader.Validate("BET FN Agency No", GetDefaultAgencyByVendorNo(PurchaseHeader."Buy-from Vendor No."));
        PurchaseHeader.Validate("BET FN Factory No", GetDefaultFactoryByVendorNo(PurchaseHeader."Buy-from Vendor No."));

    end;

    procedure SetFactoryCertified(var PurchaseHeader: Record Vendor; var xPurchaseHeader: Record Vendor; CurrFieldNo: Integer)
    var
        BETFNFactoriesAssigned: Record "BET FN Factories Assigned";
        OnlyFactoryVendorsCanBeCertifiedErr: Label 'Only vendors of type factory can be certified.';
    begin
        if PurchaseHeader.IsTemporary() then
            exit;

        if PurchaseHeader."BET FN Factory Certified" and
            (PurchaseHeader."BET FN Factory Certified" <> xPurchaseHeader."BET FN Factory Certified") and
            (CurrFieldNo = PurchaseHeader.FieldNo(PurchaseHeader."BET FN Factory Certified"))
        then
            if PurchaseHeader."BET FN Vendor Type" <> PurchaseHeader."BET FN Vendor Type"::Factory then
                Error(OnlyFactoryVendorsCanBeCertifiedErr);

        BETFNFactoriesAssigned.Reset();
        BETFNFactoriesAssigned.SetRange("Factory No.", PurchaseHeader."No.");
        BETFNFactoriesAssigned.LockTable();
        if not BETFNFactoriesAssigned.IsEmpty() then
            BETFNFactoriesAssigned.ModifyAll(Certified, PurchaseHeader."BET FN Factory Certified");
    end;

    local procedure ClearAgencyFieldsOnPurchaseHeader(var PurchaseHeader: Record "Purchase Header")
    begin
        PurchaseHeader."BET FN Agency Name" := '';
        PurchaseHeader."BET FN Agency Name 2" := '';
        PurchaseHeader."BET FN Agency Address" := '';
        PurchaseHeader."BET FN Agency Address 2" := '';
        PurchaseHeader."BET FN Agency City" := '';
        PurchaseHeader."BET FN Agency Posting Code" := '';
        PurchaseHeader."BET FN Agency County" := '';
        PurchaseHeader."BET FN Agency Country Rgn Code" := '';
    end;

    local procedure ClearFactoryFieldsOnPurchaseHeader(var PurchaseHeader: Record "Purchase Header")
    begin
        PurchaseHeader."BET FN Factory Name" := '';
    end;

    local procedure FillAgencyFieldsOnPurchaseHeader(var PurchaseHeader: Record "Purchase Header"; Vendor: Record Vendor)
    begin
        PurchaseHeader."BET FN Agency Name" := Vendor.Name;
        PurchaseHeader."BET FN Agency Name 2" := Vendor."Name 2";
        PurchaseHeader."BET FN Agency Address" := Vendor.Address;
        PurchaseHeader."BET FN Agency Address 2" := Vendor."Address 2";
        PurchaseHeader."BET FN Agency City" := Vendor.City;
        PurchaseHeader."BET FN Agency Posting Code" := Vendor."Post Code";
        PurchaseHeader."BET FN Agency County" := Vendor.County;
        PurchaseHeader."BET FN Agency Country Rgn Code" := Vendor."Country/Region Code";
    end;

    local procedure FillFactoryFieldsOnPurchaseHeader(var PurchaseHeader: Record "Purchase Header"; Vendor: Record Vendor)
    begin
        PurchaseHeader."BET FN Factory Name" := Vendor.Name;
    end;

    local procedure GetDefaultAgencyByVendorNo(BuyFromVendorNo: Code[20]): Code[20]
    var
        BETFNAgenciesAssigned: Record "BET FN Agencies Assigned";
    begin
        BETFNAgenciesAssigned.Reset();
        BETFNAgenciesAssigned.SetRange("Vendor No.", BuyFromVendorNo);
        BETFNAgenciesAssigned.SetRange(Default, true);
        if BETFNAgenciesAssigned.IsEmpty() then
            BETFNAgenciesAssigned.SetRange(Default);
        if BETFNAgenciesAssigned.FindFirst() then
            exit(BETFNAgenciesAssigned."Agency No.");

        exit('');
    end;

    local procedure GetDefaultFactoryByVendorNo(BuyFromVendorNo: Code[20]): Code[20]
    var
        BETFNFactoriesAssigned: Record "BET FN Factories Assigned";
    begin
        BETFNFactoriesAssigned.Reset();
        BETFNFactoriesAssigned.SetRange("Vendor No.", BuyFromVendorNo);
        BETFNFactoriesAssigned.SetRange(Default, true);
        if BETFNFactoriesAssigned.IsEmpty() then
            BETFNFactoriesAssigned.SetRange(Default);
        if BETFNFactoriesAssigned.FindFirst() then
            exit(BETFNFactoriesAssigned."Factory No.");

        exit('');
    end;
}

