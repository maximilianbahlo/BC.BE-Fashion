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

        with Rec do
            if ("Vendor Type" <> xRec."Vendor Type") and
               (xRec."Vendor Type" <> xRec."Vendor Type"::Vendor)
            then
                case xRec."Vendor Type" of
                    xRec."Vendor Type"::Agency:
                        begin
                            AgenciesAssigned_LT.Reset();
                            AgenciesAssigned_LT.SetCurrentKey("Agency No.");
                            AgenciesAssigned_LT.SetRange("Agency No.", "No.");
                            if not AgenciesAssigned_LT.IsEmpty() then
                                Error(CannotBeChangedErr, FieldCaption("Vendor Type"), AgenciesAssigned_LT.TableCaption());
                        end;
                    xRec."Vendor Type"::Factory:
                        begin
                            FactoriesAssigned_LT.Reset();
                            FactoriesAssigned_LT.SetCurrentKey("Factory No.");
                            FactoriesAssigned_LT.SetRange("Factory No.", "No.");
                            if not FactoriesAssigned_LT.IsEmpty() then
                                Error(CannotBeChangedErr, FieldCaption("Vendor Type"), FactoriesAssigned_LT.TableCaption());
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

        with Rec do begin
            if "Factory Certified" and
               ("Factory Certified" <> xRec."Factory Certified") and
               (CurrFieldNo = FieldNo("Factory Certified"))
            then
                if "Vendor Type" <> "Vendor Type"::Factory then
                    Error(OnlyFactoryVendorsCanBeCertifiedErr);

            FactoriesAssigned_LT.Reset();
            FactoriesAssigned_LT.SetCurrentKey("Factory No.");
            FactoriesAssigned_LT.SetRange("Factory No.", "No.");
            if not FactoriesAssigned_LT.IsEmpty() then
                FactoriesAssigned_LT.ModifyAll(Certified, "Factory Certified");
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateBuyFromVendor(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        with Rec do begin
            if "Document Type" <> "Document Type"::Order then
                exit;

            if xRec."Buy-from Vendor No." <> "Buy-from Vendor No." then begin
                Validate("Agency No.", '');
                Validate("Factory No.", '');
            end;

            Validate("Agency No.", GetDefaultAgencyByVendorNo("Buy-from Vendor No."));
            Validate("Factory No.", GetDefaultFactoryByVendorNo("Buy-from Vendor No."));
        end;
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

        with Rec do begin
            if "Agency No." <> xRec."Agency No." then
                TestField(Status, Status::Open);

            PurchHeaderExt_LT.LockTable();
            if PurchHeaderExt_LT.Get("Document Type", "No.") then begin    //beterna DAN 16.10.17 IF

                if Vendor_LT.Get("Agency No.") then begin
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
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAgencyCity(var Rec: Record "Purchase Header Extended"; var xRec: Record "Purchase Header Extended"; CurrFieldNo: Integer)
    var
        PostCode_LT: Record "Post Code";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        with Rec do
            PostCode_LT.ValidateCity("Agency City", "Agency Post Code", "Agency County", "Agency Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed());
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAgencyPostCode(var Rec: Record "Purchase Header Extended"; var xRec: Record "Purchase Header Extended"; CurrFieldNo: Integer)
    var
        PostCode_LT: Record "Post Code";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        with Rec do
            PostCode_LT.ValidatePostCode("Agency City", "Agency Post Code", "Agency County", "Agency Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed());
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

        with Rec do begin
            if "Factory No." <> xRec."Factory No." then
                TestField(Status, Status::Open);

            PurchHeaderExt_LT.LockTable();
            if PurchHeaderExt_LT.Get("Document Type", "No.") then begin              //beterna DAN 16.10.17 IF

                if Vendor_LT.Get("Factory No.") then begin
                    Vendor_LT.TestField("Vendor Type", Vendor_LT."Vendor Type"::Factory);

                    PurchHeaderExt_LT."Factory Name" := Vendor_LT.Name;
                end else
                    PurchHeaderExt_LT."Factory Name" := '';

                PurchHeaderExt_LT.Modify();
            end;                                                                    //beterna DAN 16.10.17 Ende IF
        end;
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
            PurchRcptHeaderExt_PT."Agency Name" := PurchHeaderExt_LT."Agency Name";
            PurchRcptHeaderExt_PT."Agency Name 2" := PurchHeaderExt_LT."Agency Name 2";
            PurchRcptHeaderExt_PT."Agency Address" := PurchHeaderExt_LT."Agency Address";
            PurchRcptHeaderExt_PT."Agency Address 2" := PurchHeaderExt_LT."Agency Address 2";
            PurchRcptHeaderExt_PT."Agency City" := PurchHeaderExt_LT."Agency City";
            PurchRcptHeaderExt_PT."Agency Post Code" := PurchHeaderExt_LT."Agency Post Code";
            PurchRcptHeaderExt_PT."Agency County" := PurchHeaderExt_LT."Agency County";
            PurchRcptHeaderExt_PT."Agency Country/Region Code" := PurchHeaderExt_LT."Agency Country/Region Code";
            PurchRcptHeaderExt_PT."Factory Name" := PurchHeaderExt_LT."Factory Name";
        end;
    end;

    [Scope('OnPrem')]
    procedure FromPurchHeaderExt2PurchHeaderArchiveExt(var PurchHeaderArchiveExt_PT: Record "Purch. Header Archive Extended"; PurchHeaderArchive_PT: Record "Purchase Header Archive")
    var
        PurchHeaderExt_LT: Record "Purchase Header Extended";
    begin
        // beterna FD 23.05.17
        if PurchHeaderExt_LT.Get(PurchHeaderArchive_PT."Document Type", PurchHeaderArchive_PT."No.") then begin
            PurchHeaderArchiveExt_PT."Agency Name" := PurchHeaderExt_LT."Agency Name";
            PurchHeaderArchiveExt_PT."Agency Name 2" := PurchHeaderExt_LT."Agency Name 2";
            PurchHeaderArchiveExt_PT."Agency Address" := PurchHeaderExt_LT."Agency Address";
            PurchHeaderArchiveExt_PT."Agency Address 2" := PurchHeaderExt_LT."Agency Address 2";
            PurchHeaderArchiveExt_PT."Agency City" := PurchHeaderExt_LT."Agency City";
            PurchHeaderArchiveExt_PT."Agency Post Code" := PurchHeaderExt_LT."Agency Post Code";
            PurchHeaderArchiveExt_PT."Agency County" := PurchHeaderExt_LT."Agency County";
            PurchHeaderArchiveExt_PT."Agency Country/Region Code" := PurchHeaderExt_LT."Agency Country/Region Code";
            PurchHeaderArchiveExt_PT."Factory Name" := PurchHeaderExt_LT."Factory Name";
        end;
    end;
}

