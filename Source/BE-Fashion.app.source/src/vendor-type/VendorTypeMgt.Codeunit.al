/// <summary>
/// [vendor-type]
/// Modules: 
/// </summary>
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
    procedure CheckIfChangeOfVendorTypeIsAllowed(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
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
    procedure SetFactoryCertified(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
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
    procedure GetAgencyFieldsFromVendor(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        Vendor_LT: Record Vendor;
        PurchHeader_LT: Record "Purchase Header";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        if Rec."Agency No." <> xRec."Agency No." then
            Rec.TestStatusOpen();

        PurchHeader_LT.LockTable();
        if PurchHeader_LT.Get(Rec."Document Type", Rec."No.") then begin
            //beterna DAN 16.10.17 IF
            if Vendor_LT.Get(Rec."Agency No.") then begin
                Vendor_LT.TestField("Vendor Type", Vendor_LT."Vendor Type"::Agency);

                PurchHeader_LT."Agency Name" := Vendor_LT.Name;
                PurchHeader_LT."Agency Name 2" := Vendor_LT."Name 2";
                PurchHeader_LT."Agency Address" := Vendor_LT.Address;
                PurchHeader_LT."Agency Address 2" := Vendor_LT."Address 2";
                PurchHeader_LT."Agency City" := Vendor_LT.City;
                PurchHeader_LT."Agency Post Code" := Vendor_LT."Post Code";
                PurchHeader_LT."Agency County" := Vendor_LT.County;
                PurchHeader_LT."Agency Country/Region Code" := Vendor_LT."Country/Region Code";
            end else begin
                PurchHeader_LT."Agency Name" := '';
                PurchHeader_LT."Agency Name 2" := '';
                PurchHeader_LT."Agency Address" := '';
                PurchHeader_LT."Agency Address 2" := '';
                PurchHeader_LT."Agency City" := '';
                PurchHeader_LT."Agency Post Code" := '';
                PurchHeader_LT."Agency County" := '';
                PurchHeader_LT."Agency Country/Region Code" := '';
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

        PostCode_LT.ValidateCity(Rec."Agency City", Rec."Agency Post Code", Rec."Agency County", Rec."Agency Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed());
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAgencyPostCode(Rec: Record "Purchase Header"; xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    var
        PostCode_LT: Record "Post Code";
    begin
        //Aufruf über CU 5407811 T_38_PurchHeader_EH
        if Rec.IsTemporary() then
            exit;

        PostCode_LT.ValidatePostCode(Rec."Agency City", Rec."Agency Post Code", Rec."Agency County", Rec."Agency Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed());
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

        if Rec."Factory No." <> xRec."Factory No." then
            Rec.TestStatusOpen();

        PurchHeader_LT.LockTable();
        if PurchHeader_LT.Get(Rec."Document Type", Rec."No.") then begin
            //beterna DAN 16.10.17 IF
            if Vendor_LT.Get(Rec."Factory No.") then begin
                Vendor_LT.TestField("Vendor Type", Vendor_LT."Vendor Type"::Factory);

                PurchHeader_LT."Factory Name" := Vendor_LT.Name;
            end else
                PurchHeader_LT."Factory Name" := '';

            PurchHeader_LT.Modify();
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
}

