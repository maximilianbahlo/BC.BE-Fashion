codeunit 5407718 "Vendor Type Mgt."
{
    // beterna FD 09.03.17  - #867 New object
    // beterna FD 10.03.17  - temporary
    // beterna FD 23.05.17  - Umstellung auf extended Tabellen
    // beterna DAN 16.10.17 - Absicherung, wenn Validate Vendor vor Insert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateVendorType(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    var
        AgenciesAssigned_LT: Record "Agencies Assigned";
        FactoriesAssigned_LT: Record "Factories Assigned";
        CannotBeChangedErr: Label '%1 cannot be changed. Found at least one relating entry in table %2.', Comment = '%1 %2';
    begin
        //Aufruf über CU 5407810 T_23_Vendor_EH
        if Rec.IsTemporary() then
            exit;

        if (Rec."Vendor Type" <> xRec."Vendor Type") and
               (xRec."Vendor Type" <> xRec."Vendor Type"::Vendor)
            then
            case xRec."Vendor Type" of
                xRec."Vendor Type"::Agency:
                    begin
                        AgenciesAssigned_LT.Reset();
                        AgenciesAssigned_LT.SetCurrentKey("Agency No.");
                        AgenciesAssigned_LT.SetRange("Agency No.", Rec."No.");
                        if not AgenciesAssigned_LT.IsEmpty() then
                            Error(CannotBeChangedErr, Rec.FieldCaption(Rec."Vendor Type"), AgenciesAssigned_LT.TableCaption());
                    end;
                xRec."Vendor Type"::Factory:
                    begin
                        FactoriesAssigned_LT.Reset();
                        FactoriesAssigned_LT.SetCurrentKey("Factory No.");
                        FactoriesAssigned_LT.SetRange("Factory No.", Rec."No.");
                        if not FactoriesAssigned_LT.IsEmpty() then
                            Error(CannotBeChangedErr, Rec.FieldCaption(Rec."Vendor Type"), FactoriesAssigned_LT.TableCaption());
                    end;
            end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFactoryCertified(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    var
        FactoriesAssigned_LT: Record "Factories Assigned";
        OnlyFactoryVendorsCanBeCertifiedErr: Label 'Only vendors of type factory can be certified.';
    begin
        //Aufruf über CU 5407810 T_23_Vendor_EH
        if Rec.IsTemporary() then
            exit;

        if Rec."Factory Certified" and
            (Rec."Factory Certified" <> xRec."Factory Certified") and
            (CurrFieldNo = Rec.FieldNo(Rec."Factory Certified"))
        then
            if Rec."Vendor Type" <> Rec."Vendor Type"::Factory then
                Error(OnlyFactoryVendorsCanBeCertifiedErr);

        FactoriesAssigned_LT.Reset();
        FactoriesAssigned_LT.SetCurrentKey("Factory No.");
        FactoriesAssigned_LT.SetRange("Factory No.", Rec."No.");
        if not FactoriesAssigned_LT.IsEmpty() then
            FactoriesAssigned_LT.ModifyAll(Certified, Rec."Factory Certified");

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
            Rec.Validate(Rec."Agency No.", '');
            Rec.Validate(Rec."Factory No.", '');
        end;

        Rec.Validate(Rec."Agency No.", GetDefaultAgencyByVendorNo(Rec."Buy-from Vendor No."));
        Rec.Validate(Rec."Factory No.", GetDefaultFactoryByVendorNo(Rec."Buy-from Vendor No."));

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAgencyNo(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        Vendor_LT: Record Vendor;
        PurchHeaderExt_LT: Record "Purchase Header Extended";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        if Rec."Agency No." <> xRec."Agency No." then
            Rec.TestStatusOpen();

        PurchHeaderExt_LT.LockTable();
        if PurchHeaderExt_LT.Get(Rec."Document Type", Rec."No.") then begin
            //beterna DAN 16.10.17 IF
            if Vendor_LT.Get(Rec."Agency No.") then begin
                Vendor_LT.TestField("Vendor Type", Vendor_LT."Vendor Type"::Agency);

                PurchHeaderExt_LT."Agency Name" := Vendor_LT.Name;
                PurchHeaderExt_LT."Agency Name 2" := Vendor_LT."Name 2";
                PurchHeaderExt_LT."Agency Address" := Vendor_LT.Address;
                PurchHeaderExt_LT."Agency Address 2" := Vendor_LT."Address 2";
                PurchHeaderExt_LT."Agency City" := Vendor_LT.City;
                PurchHeaderExt_LT."Agency Post Code" := Vendor_LT."Post Code";
                PurchHeaderExt_LT."Agency County" := Vendor_LT.County;
                PurchHeaderExt_LT."Agency Country/Region Code" := Vendor_LT."Country/Region Code";
            end else begin
                PurchHeaderExt_LT."Agency Name" := '';
                PurchHeaderExt_LT."Agency Name 2" := '';
                PurchHeaderExt_LT."Agency Address" := '';
                PurchHeaderExt_LT."Agency Address 2" := '';
                PurchHeaderExt_LT."Agency City" := '';
                PurchHeaderExt_LT."Agency Post Code" := '';
                PurchHeaderExt_LT."Agency County" := '';
                PurchHeaderExt_LT."Agency Country/Region Code" := '';
            end;

            PurchHeaderExt_LT.Modify();
        end;                                                           //beterna DAN 16.10.17 Ende IF
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAgencyCity(var Rec: Record "Purchase Header Extended"; var xRec: Record "Purchase Header Extended"; CurrFieldNo: Integer)
    var
        PostCode_LT: Record "Post Code";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        PostCode_LT.ValidateCity(Rec."Agency City", Rec."Agency Post Code", Rec."Agency County", Rec."Agency Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed());
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAgencyPostCode(var Rec: Record "Purchase Header Extended"; var xRec: Record "Purchase Header Extended"; CurrFieldNo: Integer)
    var
        PostCode_LT: Record "Post Code";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        PostCode_LT.ValidatePostCode(Rec."Agency City", Rec."Agency Post Code", Rec."Agency County", Rec."Agency Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed());
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFactoryNo(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        Vendor_LT: Record Vendor;
        PurchHeaderExt_LT: Record "Purchase Header Extended";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        if Rec."Factory No." <> xRec."Factory No." then
            Rec.TestStatusOpen();

        PurchHeaderExt_LT.LockTable();
        if PurchHeaderExt_LT.Get(Rec."Document Type", Rec."No.") then begin
            //beterna DAN 16.10.17 IF
            if Vendor_LT.Get(Rec."Factory No.") then begin
                Vendor_LT.TestField("Vendor Type", Vendor_LT."Vendor Type"::Factory);

                PurchHeaderExt_LT."Factory Name" := Vendor_LT.Name;
            end else
                PurchHeaderExt_LT."Factory Name" := '';

            PurchHeaderExt_LT.Modify();
        end;                                                                    //beterna DAN 16.10.17 Ende IF
    end;

    local procedure GetDefaultAgencyByVendorNo(BuyFromVendorNo_P: Code[20]): Code[20]
    var
        AgenciesAssigned_LT: Record "Agencies Assigned";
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
        FactoriesAssigned_LT: Record "Factories Assigned";
    begin
        FactoriesAssigned_LT.Reset();
        FactoriesAssigned_LT.SetRange("Vendor No.", BuyFromVendorNo_P);
        FactoriesAssigned_LT.SetRange(Default, true);
        if FactoriesAssigned_LT.IsEmpty() then
            FactoriesAssigned_LT.SetRange(Default);
        if FactoriesAssigned_LT.FindFirst() then
            exit(FactoriesAssigned_LT."Factory No.");
    end;

    [Scope('OnPrem')]
    procedure FromPurchHeaderExt2PurchRcptHeaderExt(var PurchRcptHeaderExt_PT: Record "Purch. Rcpt. Header Extended"; PurchRcptHeader_PT: Record "Purch. Rcpt. Header")
    var
        PurchHeaderExt_LT: Record "Purchase Header Extended";
    begin
        // beterna FD 23.05.17
        if PurchHeaderExt_LT.Get(PurchHeaderExt_LT."Document Type"::Order, PurchRcptHeader_PT."Order No.") then begin
            PurchRcptHeaderExt_PT.TransferFields(PurchHeaderExt_LT, FALSE);
        end;
    end;

    [Scope('OnPrem')]
    procedure FromPurchHeaderExt2PurchHeaderArchiveExt(var PurchHeaderArchiveExt_PT: Record "Purch. Header Archive Extended"; PurchHeaderArchive_PT: Record "Purchase Header Archive")
    var
        PurchHeaderExt_LT: Record "Purchase Header Extended";
    begin
        // beterna FD 23.05.17
        if PurchHeaderExt_LT.Get(PurchHeaderArchive_PT."Document Type", PurchHeaderArchive_PT."No.") then begin
            PurchHeaderArchiveExt_PT.TransferFields(PurchHeaderExt_LT, FALSE);
        end;
    end;
}

