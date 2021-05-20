/// <summary>
/// [customer-structure]
/// Modules: 
/// </summary>
codeunit 5407529 "BET FN Customer Structure Mgt"
{
    // BEDAV LT 01.07.16 UpdateDCAdressData-->EDI Feld nicht mehr vorhanden
    // beterna SFI 10.08.18 Anp. Handling, Wenn Orga oder Stammhaus geändert wird, muss Adresse vorher gelöscht werden


    trigger OnRun()
    begin
    end;

    var
        CompanyFilter_GT: Record Company;
        CustNoFilter_G: Text[100];
        CustNameFilter_G: Text[250];
        CustSearchNameFilter_G: Text[100];
        ShowCompleteStructure_G: Boolean;
        ShowShipToAdresses_G: Boolean;
        CustEDIPartnerCodeFilter_G: Text[100];
        DivisionNoFilter_G: Text[100];
        BranchNoFilter_G: Text[100];
        PostCodeFilter_G: Text[100];
        CountryRegionCodeFilter_G: Text[100];
        ShowCase0InSingleLine_G: Boolean;
        SearchOption_G: Option "Teil des Feldinhaltes suchen","Nur ganzes Feld suchen","Am Beginn des Feldes";
        ParaTallSmall_G: Code[10];
        CityFilter_G: Text[100];
        InsertCounter_G: Integer;

    // Customer Functions

    [Scope('OnPrem')]
    procedure TraverseCustomers(var CustStructBuffer_PTT: Record "BET FN Customer Structure Buf" temporary)
    var
        Customer_LT: Record Customer;
        Customer2_LT: Record Customer;
        TempCustomerHeadEstablishBuffer_LTT: Record Customer temporary;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EntryNo_L: Integer;
        IsHandled: Boolean;
        NoCustomersFoundErr: Label 'No customers found that match the search criteria.';
    begin
        //erstellt Kundenbaumstruktur.
        IsHandled := false;
        OnBeforeTraverseCustomers(CustStructBuffer_PTT);
        if IsHandled then
            exit;

        if CustStructBuffer_PTT.FindLast() then
            EntryNo_L := CustStructBuffer_PTT."Entry No."
        else
            EntryNo_L := 0;

        if CompanyFilter_GT.Name <> '' then begin
            Customer_LT.ChangeCompany(CompanyFilter_GT.Name);
        end;

        Customer_LT.Reset();
        Customer_LT.SetCurrentKey("BET FN Head Establishment No", "BET FN Organization Unit No");
        ApplyFiltersOnCustomer(Customer_LT);
        if Customer_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(Customer_LT.Count(), Customer_LT.TableCaption());
            repeat
                DialogMgt_LC.UpdateDialog(0);
                if Customer_LT."BET FN Head Establishment No" <> '' then begin
                    // Alle Head Establ. werden in einem Buffer abgelegt.
                    // Falls zug. Head Establ. noch nicht im Buffer, dieses anlegen und Struktur erstellen.
                    if not TempCustomerHeadEstablishBuffer_LTT.Get(Customer_LT."BET FN Head Establishment No") then begin
                        Customer2_LT.Get(Customer_LT."BET FN Head Establishment No");
                        TempCustomerHeadEstablishBuffer_LTT.Init();
                        TempCustomerHeadEstablishBuffer_LTT.TransferFields(Customer2_LT);
                        TempCustomerHeadEstablishBuffer_LTT.Insert();
                        CreateOneHeadEstablishmentStructure(CustStructBuffer_PTT, Customer2_LT, EntryNo_L);
                    end;
                end;
            until Customer_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end else begin
            Error(NoCustomersFoundErr);
        end;

        if CustStructBuffer_PTT.FindFirst() then;
    end;

    [Scope('OnPrem')]
    procedure ApplyFiltersOnCustomer(var Customer_PT: Record Customer)
    begin
        //filtert Customer_PT mit den globalen Filtern ab.

        if CustNoFilter_G <> '' then
            Customer_PT.SetFilter("No.", CustNoFilter_G);

        if CustNameFilter_G <> '' then
            Customer_PT.SetFilter(Name, GetFilterString(CustNameFilter_G));

        if CustSearchNameFilter_G <> '' then
            Customer_PT.SetFilter("Search Name", GetFilterString(CustSearchNameFilter_G));

        if CustEDIPartnerCodeFilter_G <> '' then
            Customer_PT.SetFilter("BET FN EDI Partner Code", GetFilterString(CustEDIPartnerCodeFilter_G));

        if DivisionNoFilter_G <> '' then
            Customer_PT.SetFilter("BET FN Division No", GetFilterString(DivisionNoFilter_G));

        if BranchNoFilter_G <> '' then
            Customer_PT.SetFilter("BET FN Branch No", GetFilterString(BranchNoFilter_G));

        if PostCodeFilter_G <> '' then
            Customer_PT.SetFilter("Post Code", GetFilterString(PostCodeFilter_G));

        if CountryRegionCodeFilter_G <> '' then
            Customer_PT.SetFilter("Country/Region Code", GetFilterString(CountryRegionCodeFilter_G));


        /*
        CASE InactiveFilter_G OF
          InactiveFilter_G::Active:
            Customer_PT.SetRange(Inactive,FALSE);
          InactiveFilter_G::Inactive:
            Customer_PT.SetRange(Inactive,TRUE);
          InactiveFilter_G::All:
            Customer_PT.SetRange(Inactive);
        end;
        */

        if CityFilter_G <> '' then
            Customer_PT.SetFilter(City, GetFilterString(CityFilter_G));

        OnAfterApplyFiltersOnCustomer(Customer_PT);

    end;

    [Scope('OnPrem')]
    procedure ApplyActivityFilterOnCustomer(var Customer_PT: Record Customer)
    begin
        // filtert Customer_PT mit Aktivitätsfilter ab.
        /*
        CASE InactiveFilter_G OF
          InactiveFilter_G::Active:
            Customer_PT.SetRange(Inactive,FALSE);
          InactiveFilter_G::Inactive:
            Customer_PT.SetRange(Inactive,TRUE);
          InactiveFilter_G::All:
            Customer_PT.SetRange(Inactive);
        end;
        */

    end;

    [Scope('OnPrem')]
    procedure SetFilters(CustNoFilter_P: Text[100]; CustNameFilter_P: Text[250]; CustSearchNameFilter_P: Text[100]; CustEDIPartnerCodeFilter_P: Text[100]; ShowCompleteStructure_P: Boolean; ShowShipToAdresses_P: Boolean; DivisionNoFilter_P: Text[100]; BranchNoFilter_P: Text[100]; PostCodeFilter_P: Text[100]; CountryRegionCodeFilter_P: Text[100]; InactiveFilter_P: Option All,Active,Inactive; ShowCase0InSingleLine_P: Boolean; SearchOption_P: Option "Teil des Feldinhaltes suchen","Nur ganzes Feld suchen","Am Beginn des Feldes"; ParaTallSmall_P: Code[10]; CityFilter_P: Text[100]; CompanyFilter_PT: Record Company)
    begin
        CustNoFilter_G := CustNoFilter_P;
        CustNameFilter_G := CustNameFilter_P;
        CustSearchNameFilter_G := CustSearchNameFilter_P;
        ShowCompleteStructure_G := ShowCompleteStructure_P;
        ShowShipToAdresses_G := ShowShipToAdresses_P;
        CustEDIPartnerCodeFilter_G := CustEDIPartnerCodeFilter_P;

        DivisionNoFilter_G := DivisionNoFilter_P;
        BranchNoFilter_G := BranchNoFilter_P;
        PostCodeFilter_G := PostCodeFilter_P;
        CountryRegionCodeFilter_G := CountryRegionCodeFilter_P;
        ShowCase0InSingleLine_G := ShowCase0InSingleLine_P;

        SearchOption_G := SearchOption_P;
        ParaTallSmall_G := ParaTallSmall_P;

        CityFilter_G := CityFilter_P;
        CompanyFilter_GT := CompanyFilter_PT;
    end;

    [Scope('OnPrem')]
    procedure SetCustomerStructureSorting(var Customer_PT: Record Customer)
    begin
        case true of
            Customer_PT."BET FN Is Head Establishment":
                Customer_PT."BET FN Customer Struc Sortg" := 10;
            Customer_PT."BET FN Is Organization Unit":
                Customer_PT."BET FN Customer Struc Sortg" := 20;
            else
                Customer_PT."BET FN Customer Struc Sortg" := 90;
        end;
    end;

    local procedure GetFilterString(FilterString_P: Text[1024]): Text[1024]
    begin
        // Parametergaenzung fuer Filter, Aus Artikelsuche.
        //Teil des Feldinhaltes suchen,Nur ganzes Feld suchen,Am Beginn des Feldes
        if FilterString_P <> '' then begin
            case SearchOption_G of
                1:
                    exit(ParaTallSmall_G + FilterString_P);
                2:
                    exit(ParaTallSmall_G + FilterString_P + '*');
                0:
                    exit(ParaTallSmall_G + '*' + FilterString_P + '*');
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetOrganizationUnits(CustomerNo_P: Code[20]; var Customer_PT: Record Customer)
    begin
        Customer_PT.Reset();
        Customer_PT.SetCurrentKey("BET FN Head Establishment No", "BET FN Organization Unit No");
        //Customer_PT.SetRange("MDM Show",TRUE); wird in IsOrganizationUnitInFilter abgefiltert.
        Customer_PT.SetRange("BET FN Is Organization Unit", true);
        Customer_PT.SetRange("BET FN Head Establishment No", CustomerNo_P);
    end;

    [Scope('OnPrem')]
    procedure GetCustomers(CustomerNo_P: Code[20]; var Customer_PT: Record Customer)
    begin
        Customer_PT.Reset();
        Customer_PT.SetCurrentKey("BET FN Head Establishment No", "BET FN Organization Unit No");
        Customer_PT.SetRange("BET FN Is Customer", true);
        Customer_PT.SetRange("BET FN Organization Unit No", CustomerNo_P);
    end;

    [Scope('OnPrem')]
    procedure GetInsertCounter(): Integer
    begin
        exit(InsertCounter_G);
    end;

    [Scope('OnPrem')]
    procedure IsOrganizationUnitInFilter(Customer_PT: Record Customer): Boolean
    var
        Customer_LT: Record Customer;
    begin
        GetOrganizationUnits(Customer_PT."BET FN Head Establishment No", Customer_LT);

        if CompanyFilter_GT.Name <> '' then begin
            Customer_LT.ChangeCompany(CompanyFilter_GT.Name);
        end;

        ApplyFiltersOnCustomer(Customer_LT);


        if Format(Customer_LT.GetFilter("No.")) = '' then
            Customer_LT.SetRange("No.", Customer_PT."No.");

        if Customer_LT.FindSet() then begin
            repeat
                if Customer_LT."No." = Customer_PT."No." then
                    exit(true);
            until Customer_LT.Next() = 0;
        end;

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure CreateOneHeadEstablishmentStructure(var CustStructBuffer_PTT: Record "BET FN Customer Structure Buf" temporary; Customer_PT: Record Customer; var EntryNo_P: Integer)
    var
        Customer2_LT: Record Customer;
        Customer3_LT: Record Customer;
        TempCustStructBuffer_LTT: Record "BET FN Customer Structure Buf" temporary;
    begin
        //erstellt einen Stammhaus-Knoten mit abgehaengten zugehoerigen Org.Einheiten und Kunden.
        InsertBufferLine(CustStructBuffer_PTT, EntryNo_P, 0, TempCustStructBuffer_LTT."Line Type"::"Head Establishment", Customer_PT);
        InsertShipToAdressBufferLines(CustStructBuffer_PTT, EntryNo_P, 1, Customer_PT."No.");

        // Bei Fall 0 keine weiteren Zeilen - bis auf weiteres auskommentiert
        //IF ShowCase0InSingleLine_G AND Customer_PT."Is Head Establishment" AND Customer_PT."Is Organization Unit" AND Customer_PT."Is Customer" then begin
        //  exit;
        //end;
        //

        // Filter Mandantensichtbarkeit
        if CompanyFilter_GT.Name <> '' then begin
            Customer3_LT.ChangeCompany(CompanyFilter_GT.Name);
        end;

        // Organization Units
        GetOrganizationUnits(Customer_PT."No.", Customer2_LT);
        if Customer2_LT.FindSet() then begin
            repeat
                //Customers
                GetCustomers(Customer2_LT."No.", Customer3_LT);
                if not ShowCompleteStructure_G then begin
                    ApplyFiltersOnCustomer(Customer3_LT);
                end else begin
                    ApplyActivityFilterOnCustomer(Customer3_LT); //Nur Aktivität soll gefiltert werden
                end;

                if Customer3_LT.FindSet() then begin
                    InsertBufferLine(CustStructBuffer_PTT, EntryNo_P, 1, TempCustStructBuffer_LTT."Line Type"::"Organization Unit", Customer2_LT);
                    InsertShipToAdressBufferLines(CustStructBuffer_PTT, EntryNo_P, 2, Customer2_LT."No.");
                    repeat
                        InsertBufferLine(CustStructBuffer_PTT, EntryNo_P, 2, TempCustStructBuffer_LTT."Line Type"::Customer, Customer3_LT);
                        InsertShipToAdressBufferLines(CustStructBuffer_PTT, EntryNo_P, 3, Customer3_LT."No.");
                    until Customer3_LT.Next() = 0;
                end else begin
                    if (IsOrganizationUnitInFilter(Customer2_LT)) then begin
                        InsertBufferLine(CustStructBuffer_PTT, EntryNo_P, 1, TempCustStructBuffer_LTT."Line Type"::"Organization Unit", Customer2_LT);
                        InsertShipToAdressBufferLines(CustStructBuffer_PTT, EntryNo_P, 2, Customer2_LT."No.");
                    end;
                end;
            until Customer2_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertBufferLine(var CustStructBuffer_PTT: Record "BET FN Customer Structure Buf" temporary; var EntryNo_P: Integer; Indent_P: Integer; LineType_P: Option; Customer_PT: Record Customer)
    begin
        //traegt Customer Zeile in CustStructBuffer ein.

        CustStructBuffer_PTT.Init();
        CustStructBuffer_PTT."Entry No." := EntryNo_P;
        CustStructBuffer_PTT.Insert();

        CustStructBuffer_PTT."Indentation Level" := Indent_P;
        CustStructBuffer_PTT."Line Type" := LineType_P;
        CustStructBuffer_PTT."Customer No." := Customer_PT."No.";
        CustStructBuffer_PTT.Name := Customer_PT.Name;
        CustStructBuffer_PTT."Name 2" := Customer_PT."Name 2";
        CustStructBuffer_PTT.City := Customer_PT.City;

        CustStructBuffer_PTT."Division No." := Customer_PT."BET FN Division No";
        //CustStructBuffer_PTT.Inactive := Customer_PT.Inactive;
        CustStructBuffer_PTT."EDI Partner Code" := Customer_PT."BET FN EDI Partner Code";
        CustStructBuffer_PTT."Branch No." := Customer_PT."BET FN Branch No";
        CustStructBuffer_PTT."Search Name" := Customer_PT."Search Name";
        CustStructBuffer_PTT.Address := Customer_PT.Address;
        CustStructBuffer_PTT."Address 2" := Customer_PT."Address 2";
        CustStructBuffer_PTT."Bill-to Customer No." := Customer_PT."Bill-to Customer No.";

        CustStructBuffer_PTT."Post Code" := Customer_PT."Post Code";
        CustStructBuffer_PTT."Country/Region Code" := Customer_PT."Country/Region Code";
        CustStructBuffer_PTT."Location Code" := Customer_PT."Location Code";
        CustStructBuffer_PTT."Phone No." := Customer_PT."Phone No.";
        CustStructBuffer_PTT.Contact := Customer_PT.Contact;
        CustStructBuffer_PTT."Payment Method Code" := Customer_PT."Payment Method Code";
        CustStructBuffer_PTT."EDI Partner Code" := Customer_PT."BET FN EDI Partner Code";
        CustStructBuffer_PTT."VAT Registration No." := Customer_PT."VAT Registration No.";
        CustStructBuffer_PTT."Agent No." := Customer_PT."BET FN Agent No";
        CustStructBuffer_PTT."VAT Registration No." := Customer_PT."VAT Registration No.";
        CustStructBuffer_PTT."Responsibility Center" := Customer_PT."Responsibility Center";

        CustStructBuffer_PTT."Address 2" := Customer_PT."Address 2";

        CustStructBuffer_PTT."Customer Price Group" := Customer_PT."Customer Price Group";
        CustStructBuffer_PTT."Payment Terms Code" := Customer_PT."Payment Terms Code";
        CustStructBuffer_PTT."Salesperson Code" := Customer_PT."Salesperson Code";
        CustStructBuffer_PTT."Currency Code" := Customer_PT."Currency Code";

        CustStructBuffer_PTT."Ship-to Adress Code" := Customer_PT."BET FN Def Ship To Address";

        OnBeforeModifyBufferLine(CustStructBuffer_PTT, Customer_PT);
        CustStructBuffer_PTT.Modify();
        InsertCounter_G := InsertCounter_G + 1;

        EntryNo_P := EntryNo_P + 1;
    end;

    [Scope('OnPrem')]
    procedure InsertShipToAdressBufferLines(var CustStructBuffer_PTT: Record "BET FN Customer Structure Buf" temporary; var EntryNo_P: Integer; Indent_P: Integer; CustomerNo_P: Code[20])
    var
        ShipToAddress_LT: Record "Ship-to Address";
    begin
        //traegt Adresszeile in CustStructBuffer ein.

        if not ShowShipToAdresses_G then
            exit;

        ShipToAddress_LT.Reset();

        if CompanyFilter_GT.Name <> '' then begin
            ShipToAddress_LT.ChangeCompany(CompanyFilter_GT.Name);
        end;

        ShipToAddress_LT.SetCurrentKey("Customer No.", Code);
        ShipToAddress_LT.SetRange("Customer No.", CustomerNo_P);

        if ShipToAddress_LT.FindSet() then begin
            repeat

                CustStructBuffer_PTT.Init();
                CustStructBuffer_PTT."Entry No." := EntryNo_P;
                CustStructBuffer_PTT.Insert();

                CustStructBuffer_PTT."Indentation Level" := Indent_P;
                CustStructBuffer_PTT."Line Type" := CustStructBuffer_PTT."Line Type"::"Ship-to Address";
                CustStructBuffer_PTT."Customer No." := CustomerNo_P;
                CustStructBuffer_PTT.Name := ShipToAddress_LT.Name;
                CustStructBuffer_PTT."Name 2" := ShipToAddress_LT."Name 2";
                CustStructBuffer_PTT.City := ShipToAddress_LT.City;
                CustStructBuffer_PTT.Address := ShipToAddress_LT.Address;
                CustStructBuffer_PTT."Address 2" := ShipToAddress_LT."Address 2";
                CustStructBuffer_PTT."Source Ship-to-Addr. Cust. No." := ShipToAddress_LT."BET FN Src Shp To Addr Cust No";
                CustStructBuffer_PTT."Source Ship-to Code" := ShipToAddress_LT."BET FN Source Ship To Code";
                CustStructBuffer_PTT."Ship-to Adress Code" := ShipToAddress_LT.Code;
                CustStructBuffer_PTT."Distribution Center" := ShipToAddress_LT."BET FN Distribution Center";

                CustStructBuffer_PTT."Country/Region Code" := ShipToAddress_LT."Country/Region Code";
                CustStructBuffer_PTT."Location Code" := ShipToAddress_LT."Location Code";
                CustStructBuffer_PTT."Phone No." := ShipToAddress_LT."Phone No.";
                CustStructBuffer_PTT.Contact := ShipToAddress_LT.Contact;
                CustStructBuffer_PTT."Post Code" := ShipToAddress_LT."Post Code";

                OnBeforeModifyShipToAdressBufferLine(CustStructBuffer_PTT, ShipToAddress_LT);
                CustStructBuffer_PTT.Modify();

                EntryNo_P := EntryNo_P + 1;
            until ShipToAddress_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertNewCustomer(SourceCustomer_PT: Record Customer; LineType_P: Option "Head Establishment","Organization Unit",Customer,"Ship-to Address")
    var
        Customer_LT: Record Customer;
        ShipToAddress_LT: Record "Ship-to Address";
        ShipToAddress2_LT: Record "Ship-to Address";
        Customer2_LT: Record Customer;
        InsertBeneathQst: Label 'Customer cannot be created beneath level ''%1''. Insert beneath %2 ''%3''?', Comment = '%1 %2 %3';
    begin
        //Pruefung Erstellungsebene
        if LineType_P = LineType_P::Customer then begin
            if Confirm(InsertBeneathQst, false,
                        SourceCustomer_PT.FieldCaption("BET FN Is Customer"),
                        SourceCustomer_PT.FieldCaption("BET FN Organization Unit No"),
                        SourceCustomer_PT."BET FN Organization Unit No") then begin
                Customer2_LT.Get(SourceCustomer_PT."BET FN Organization Unit No");
                SourceCustomer_PT := Customer2_LT;
                LineType_P := LineType_P::"Organization Unit";
            end else begin
                exit;
            end;
        end;

        Customer_LT.Init();
        Customer_LT."No." := '';
        Customer_LT.Insert(true);

        // Organisationseinheit erstellen
        if LineType_P = LineType_P::"Head Establishment" then begin
            Customer_LT."BET FN Head Establishment No" := SourceCustomer_PT."No.";
            Customer_LT.Validate("BET FN Is Organization Unit", true);
        end;

        // Kunde erstellen
        if LineType_P = LineType_P::"Organization Unit" then begin
            Customer_LT."BET FN Organization Unit No" := SourceCustomer_PT."No.";
            Customer_LT."BET FN Is Customer" := true;
            Customer_LT."BET FN Head Establishment No" := SourceCustomer_PT."BET FN Head Establishment No";
        end;

        Customer_LT."Bill-to Customer No." := SourceCustomer_PT."Bill-to Customer No.";

        //Zentrallager aus Ursprungsdebitor übernehmen
        ShipToAddress_LT.Reset();
        ShipToAddress_LT.SetRange("Customer No.", SourceCustomer_PT."No.");
        ShipToAddress_LT.SetRange("BET FN Distribution Center", true);
        if ShipToAddress_LT.FindSet(true, false) then begin
            repeat
                ShipToAddress2_LT.Init();
                ShipToAddress2_LT := ShipToAddress_LT;
                ShipToAddress2_LT."Customer No." := Customer_LT."No.";
                ShipToAddress2_LT.Code := '';
                ShipToAddress2_LT."BET FN Src Shp To Addr Cust No" := ShipToAddress_LT."Customer No.";
                ShipToAddress2_LT."BET FN Source Ship To Code" := ShipToAddress_LT.Code;
                OnBeforeInsertShipToAddress(ShipToAddress2_LT, ShipToAddress_LT);
                ShipToAddress2_LT.Insert(true);
            until ShipToAddress_LT.Next() = 0;
        end;

        OnBeforeModifyNewCustomer(Customer_LT);
        Customer_LT.Modify(true);

        Page.Run(Page::"Customer Card", Customer_LT);
    end;

    [Scope('OnPrem')]
    procedure InsertNewShipToAddress(var ShiptoAddress_PT: Record "Ship-to Address")
    var
        ShipToAddress_LT: Record "Ship-to Address";
    begin
        if ShiptoAddress_PT.Code = '' then begin
            ShipToAddress_LT.Reset();
            ShipToAddress_LT.LockTable();
            ShipToAddress_LT.SetRange("Customer No.", ShiptoAddress_PT."Customer No.");
            if not ShipToAddress_LT.Find('+') then
                ShiptoAddress_PT.Code := '0001'
            else
                ShiptoAddress_PT.Code := IncStr(ShipToAddress_LT.Code);
        end;
    end;

    // DC Functions

    [Scope('OnPrem')]
    procedure SetDCAddress(Customer_PT: Record Customer)
    var
        ShipToAddress_LT: Record "Ship-to Address";
        ShipToAddress2_LT: Record "Ship-to Address";
        Index_L: Integer;
        CheckDCAddress_L: Boolean;
    begin
        //Nicht mehr aktuelle Lieferadressen löschen
        ShipToAddress_LT.Reset();
        ShipToAddress_LT.SetRange("Customer No.", Customer_PT."No.");
        if ShipToAddress_LT.FindSet(true, false) then begin
            repeat
                if (ShipToAddress_LT."BET FN Src Shp To Addr Cust No" <> '') and
                   (ShipToAddress_LT."BET FN Source Ship To Code" <> '') and
                   (ShipToAddress_LT."BET FN Src Shp To Addr Cust No" <> Customer_PT."BET FN Head Establishment No") and
                   (ShipToAddress_LT."BET FN Src Shp To Addr Cust No" <> Customer_PT."BET FN Organization Unit No")
                then begin
                    // beterna SFI 10.08.18 ...
                    ShipToAddress_LT."BET FN Source Ship To Code" := '';
                    ShipToAddress_LT."BET FN Src Shp To Addr Cust No" := '';
                    // ... beterna SFI 10.08.18
                    ShipToAddress_LT.Delete(true);
                end;
            until ShipToAddress_LT.Next() = 0;
        end;

        //Nichts vererben, wenn die Kundenstruktur leer
        if ((Customer_PT."BET FN Organization Unit No" = Customer_PT."No.") or
            (Customer_PT."BET FN Organization Unit No" = ''))
           and
           ((Customer_PT."BET FN Head Establishment No" = Customer_PT."No.") or
            (Customer_PT."BET FN Head Establishment No" = ''))
        then
            exit;

        // Lieferadresse aus 1. und 2. Ebene
        for Index_L := 1 to 2 do begin
            case Index_L of
                1:
                    CheckDCAddress_L := ((Customer_PT."BET FN Head Establishment No" <> Customer_PT."No.") and
                                          (Customer_PT."BET FN Head Establishment No" <> ''));
                2:
                    CheckDCAddress_L := ((Customer_PT."BET FN Organization Unit No" <> Customer_PT."No.") and
                                          (Customer_PT."BET FN Organization Unit No" <> ''))
                else
                    CheckDCAddress_L := false;
            end;
            if CheckDCAddress_L then begin
                ShipToAddress2_LT.Reset();
                case Index_L of
                    1:
                        ShipToAddress2_LT.SetRange("Customer No.", Customer_PT."BET FN Head Establishment No");
                    2:
                        ShipToAddress2_LT.SetRange("Customer No.", Customer_PT."BET FN Organization Unit No");
                end;
                ShipToAddress2_LT.SetRange("BET FN Distribution Center", true);
                ShipToAddress2_LT.SetRange("BET FN Src Shp To Addr Cust No", '');
                ShipToAddress2_LT.SetRange("BET FN Source Ship To Code", '');
                if ShipToAddress2_LT.FindSet() then begin
                    repeat
                        if not AddressExist(Customer_PT, ShipToAddress2_LT) then begin
                            ShipToAddress_LT.Init();
                            ShipToAddress_LT."Customer No." := Customer_PT."No.";
                            ShipToAddress_LT.Code := '';
                            ShipToAddress_LT."BET FN Distribution Center" := true;
                            ShipToAddress_LT."BET FN Src Shp To Addr Cust No" := ShipToAddress2_LT."Customer No.";
                            ShipToAddress_LT."BET FN Source Ship To Code" := ShipToAddress2_LT.Code;
                            ShipToAddress_LT.Insert(true);
                            UpdateDCAdressData(ShipToAddress2_LT, ShipToAddress_LT);
                        end;
                    until ShipToAddress2_LT.Next() = 0;
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateDCAddress(ShipToAddress_PT: Record "Ship-to Address")
    var
        ShipToAddressUpdate_LT: Record "Ship-to Address";
    begin
        if not ShipToAddress_PT."BET FN Distribution Center" then
            exit;

        ShipToAddressUpdate_LT.Reset();
        ShipToAddressUpdate_LT.SetCurrentKey("BET FN Src Shp To Addr Cust No", "BET FN Source Ship To Code");
        ShipToAddressUpdate_LT.SetRange("BET FN Src Shp To Addr Cust No", ShipToAddress_PT."Customer No.");
        ShipToAddressUpdate_LT.SetRange("BET FN Source Ship To Code", ShipToAddress_PT.Code);
        if ShipToAddressUpdate_LT.FindSet(true, false) then begin
            repeat
                UpdateDCAdressData(ShipToAddress_PT, ShipToAddressUpdate_LT);
            until ShipToAddressUpdate_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateDCAdressData(SourceShipToAddress_PT: Record "Ship-to Address"; var DestinationShipToAddress_PT: Record "Ship-to Address")
    begin
        DestinationShipToAddress_PT.Name := SourceShipToAddress_PT.Name;
        DestinationShipToAddress_PT."Name 2" := SourceShipToAddress_PT."Name 2";
        DestinationShipToAddress_PT.Address := SourceShipToAddress_PT.Address;
        DestinationShipToAddress_PT."Address 2" := SourceShipToAddress_PT."Address 2";
        DestinationShipToAddress_PT.City := SourceShipToAddress_PT.City;
        DestinationShipToAddress_PT.Contact := SourceShipToAddress_PT.Contact;
        DestinationShipToAddress_PT."Phone No." := SourceShipToAddress_PT."Phone No.";
        DestinationShipToAddress_PT."Telex No." := SourceShipToAddress_PT."Telex No.";
        DestinationShipToAddress_PT."Shipment Method Code" := SourceShipToAddress_PT."Shipment Method Code";
        DestinationShipToAddress_PT."Place of Export" := SourceShipToAddress_PT."Place of Export";
        DestinationShipToAddress_PT."Country/Region Code" := SourceShipToAddress_PT."Country/Region Code";
        DestinationShipToAddress_PT."Last Date Modified" := SourceShipToAddress_PT."Last Date Modified";
        DestinationShipToAddress_PT."Location Code" := SourceShipToAddress_PT."Location Code";
        DestinationShipToAddress_PT."Fax No." := SourceShipToAddress_PT."Fax No.";
        DestinationShipToAddress_PT."Telex Answer Back" := SourceShipToAddress_PT."Telex Answer Back";
        DestinationShipToAddress_PT."Post Code" := SourceShipToAddress_PT."Post Code";
        DestinationShipToAddress_PT.County := SourceShipToAddress_PT.County;
        DestinationShipToAddress_PT."E-Mail" := SourceShipToAddress_PT."E-Mail";
        DestinationShipToAddress_PT."Home Page" := SourceShipToAddress_PT."Home Page";
        DestinationShipToAddress_PT."Tax Area Code" := SourceShipToAddress_PT."Tax Area Code";
        DestinationShipToAddress_PT."Tax Liable" := SourceShipToAddress_PT."Tax Liable";
        DestinationShipToAddress_PT."Service Zone Code" := SourceShipToAddress_PT."Service Zone Code";

        //BEDAV LT 01.07.16 Feld nicht mehr vorhanden
        //DestinationShipToAddress_PT."EDI alternative Consignee" := SourceShipToAddress_PT."EDI alternative Consignee";

        DestinationShipToAddress_PT."Shipping Agent Code" := SourceShipToAddress_PT."Shipping Agent Code";
        DestinationShipToAddress_PT."Shipping Agent Service Code" := SourceShipToAddress_PT."Shipping Agent Service Code";
        DestinationShipToAddress_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure UpdateDCAdressInStructure(Customer_PT: Record Customer)
    var
        ShipToAddress_LT: Record "Ship-to Address";
        Index_L: Integer;
    begin
        for Index_L := 1 to 2 do begin
            ShipToAddress_LT.Reset();
            case Index_L of
                1:
                    begin
                        if Customer_PT."BET FN Head Establishment No" <> '' then
                            ShipToAddress_LT.SetRange("Customer No.", Customer_PT."BET FN Head Establishment No")
                        else
                            ShipToAddress_LT.SetRange("Customer No.", Customer_PT."No.");
                    end;
                2:
                    begin
                        if Customer_PT."BET FN Organization Unit No" <> '' then
                            ShipToAddress_LT.SetRange("Customer No.", Customer_PT."BET FN Organization Unit No")
                        else
                            exit;
                    end;
            end;
            ShipToAddress_LT.SetRange("BET FN Distribution Center", true);
            if ShipToAddress_LT.FindSet(false) then begin
                repeat
                    UpdateDCAddress(ShipToAddress_LT);
                until ShipToAddress_LT.Next() = 0;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteDCAddress(ShipToAddress_PT: Record "Ship-to Address")
    var
        ShipToAddress_LT: Record "Ship-to Address";
    begin
        ShipToAddress_PT.TestField("BET FN Src Shp To Addr Cust No", '');
        ShipToAddress_PT.TestField("BET FN Source Ship To Code", '');

        ShipToAddress_LT.Reset();
        ShipToAddress_LT.SetCurrentKey("BET FN Src Shp To Addr Cust No", "BET FN Source Ship To Code");
        ShipToAddress_LT.SetRange("BET FN Src Shp To Addr Cust No", ShipToAddress_PT."Customer No.");
        ShipToAddress_LT.SetRange("BET FN Source Ship To Code", ShipToAddress_PT.Code);
        if not ShipToAddress_LT.IsEmpty() then
            ShipToAddress_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure AddressExist(Customer_PT: Record Customer; ShipToAddress_PT: Record "Ship-to Address"): Boolean
    var
        ShipToAddress_LT: Record "Ship-to Address";
    begin
        ShipToAddress_LT.Reset();
        ShipToAddress_LT.SetRange("Customer No.", Customer_PT."No.");

        ShipToAddress_LT.SetRange(Name, ShipToAddress_PT.Name);
        ShipToAddress_LT.SetRange("Name 2", ShipToAddress_PT."Name 2");
        ShipToAddress_LT.SetRange(Address, ShipToAddress_PT.Address);
        ShipToAddress_LT.SetRange("Address 2", ShipToAddress_PT."Address 2");
        ShipToAddress_LT.SetRange(City, ShipToAddress_PT.City);
        ShipToAddress_LT.SetRange(Contact, ShipToAddress_PT.Contact);
        ShipToAddress_LT.SetRange("Post Code", ShipToAddress_PT."Post Code");
        ShipToAddress_LT.SetRange(County, ShipToAddress_PT.County);
        ShipToAddress_LT.SetRange("Country/Region Code", ShipToAddress_PT."Country/Region Code");

        exit(not ShipToAddress_LT.IsEmpty());
    end;

    // Order Functions

    [Scope('OnPrem')]
    procedure CreateSalesOrderFromCustomerStructur(var CustomerStructureBuffer_PTT: Record "BET FN Customer Structure Buf" temporary; AskConfirm_P: Boolean)
    var
        SalesHeader_LT: Record "Sales Header";
        FashionSalesOrder_LP: Page "Sales Order";
        CreateSalesOrderForCustomerQst: Label 'Would you like to Create an Sales Order for Customer %1 (%2)?\Continue?', Comment = '%1 %2';
        CancelledByUserErr: Label 'Canceled by User.';
        CreatedSalesOrderMsg: Label 'Sales Order %1 was created.', Comment = '%1';
    begin
        CustomerStructureBuffer_PTT.TestField("Customer No.");
        CustomerStructureBuffer_PTT.TestField("Line Type", CustomerStructureBuffer_PTT."Line Type"::Customer);

        if AskConfirm_P then begin
            if not Confirm(CreateSalesOrderForCustomerQst, true, CustomerStructureBuffer_PTT.Name, CustomerStructureBuffer_PTT."Customer No.") then
                Error(CancelledByUserErr);
        end;

        CreateSalesInitSalesOrder(CustomerStructureBuffer_PTT, SalesHeader_LT);

        if AskConfirm_P then begin
            Message(CreatedSalesOrderMsg, SalesHeader_LT."No.");

            Clear(FashionSalesOrder_LP);
            SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
            FashionSalesOrder_LP.SetRecord(SalesHeader_LT);
            FashionSalesOrder_LP.Run();
        end;
    end;

    procedure ProcessShipToAddrModification(var ShiptoAddress_PT: Record "Ship-to Address"; var xShiptoAddress_PT: Record "Ship-to Address"; RunTrigger_P: Boolean)
    var
        CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
        CannotModifyAddressErr: Label 'You can´t modify the Address at this Customer. \ For modifying the Address you have to use Customer %1.', Comment = '%1';
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB222 "Ship-to Address" - OnModify().
        // Fashion BEDAV SF 14.03.16
        if ShiptoAddress_PT."BET FN Src Shp To Addr Cust No" <> '' then
            Error(CannotModifyAddressErr, ShiptoAddress_PT."BET FN Src Shp To Addr Cust No");

        if ShiptoAddress_PT."BET FN Distribution Center" then
            CustomerStructureMgt_LC.UpdateDCAddress(ShiptoAddress_PT);

    end;

    local procedure CreateSalesInitSalesOrder(CustomerStructureBuffer_PTT: Record "BET FN Customer Structure Buf" temporary; var SalesHeader_PT: Record "Sales Header")
    begin
        SalesHeader_PT.Init();
        SalesHeader_PT.Validate("Document Type", SalesHeader_PT."Document Type"::Order);
        SalesHeader_PT."No." := '';
        SalesHeader_PT.Insert(true);

        SalesHeader_PT.Validate("Sell-to Customer No.", CustomerStructureBuffer_PTT."Customer No.");
        SalesHeader_PT.Modify();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTraverseCustomers(var CustStructBuffer_PTT: Record "BET FN Customer Structure Buf" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterApplyFiltersOnCustomer(var Customer_PT: Record Customer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyBufferLine(var CustStructBuffer_PTT: Record "BET FN Customer Structure Buf" temporary; Customer_PT: Record Customer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyShipToAdressBufferLine(var CustStructBuffer_PTT: Record "BET FN Customer Structure Buf" temporary; ShipToAddress_PT: Record "Ship-to Address")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyNewCustomer(var Customer_PT: Record Customer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertShipToAddress(var NewShipToAddress_PT: Record "Ship-to Address"; ShipToAddress_PT: Record "Ship-to Address")
    begin
    end;
}

