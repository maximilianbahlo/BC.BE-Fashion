/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407553 "BET FN WS Contact Import Mgt"
{
    // Fashion [be-commerce]
    // BEDAV SF 31.08.15 Debitor aktualisieren
    // BEDAV SF 15.02.16 Auskommentiert
    // Fashion beterna SFI 06.07.18 Modify auf neuer Variable, wegen Sortierung
    // beterna CLI 05.08.19 Code-Isolierung: Funktionsaufruf angepasst


    trigger OnRun()
    begin
        ImportContacts();   // für NAS
    end;

    [Scope('OnPrem')]
    procedure ImportContacts()
    var
        WebshopContact_LT: Record "BET FN WS Contact";
        WebshopContactMod_LT: Record "BET FN WS Contact";
    begin
        WebshopContact_LT.Reset();
        WebshopContact_LT.SetCurrentKey("Has Error", "Contact Created", Skip);
        WebshopContact_LT.SetRange("Has Error", false);
        WebshopContact_LT.SetRange("Contact Created", false);
        //WebshopContact_LT.SetRange(Skip,FALSE);
        if WebshopContact_LT.FindSet(true, false) then
            repeat
                WebshopContactMod_LT.Get(WebshopContact_LT."No.");//Fashion beterna SFI 06.07.18 darauffolgende Variablen WebshopContactMod_LT statt WebshopContact_LT
                if WebshopContactMod_LT.Skip then
                    ArchiveWebshopContact(WebshopContactMod_LT)
                else
                    if FindContactNo(WebshopContactMod_LT) then
                        UpdateWebshopContact(WebshopContactMod_LT)
                    else
                        ImportWebshopContact(WebshopContactMod_LT);

                Commit();
            until WebshopContact_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure ImportContact(var WebshopContact_PT: Record "BET FN WS Contact"): Code[20]
    begin
        // Funktion für die Verarbeitung eines Webshopkontakts --> Rückgabe: geänderte oder neu angelegte Kontaktnummer im Erfolgsfall
        if FindContactNo(WebshopContact_PT) then
            exit(UpdateWebshopContact(WebshopContact_PT))
        else
            exit(ImportWebshopContact(WebshopContact_PT));
    end;

    [Scope('OnPrem')]
    procedure ImportWebshopContact(var WebshopContact_PT: Record "BET FN WS Contact"): Code[20]
    var
        Contact_LT: Record Contact;
        Customer_LT: Record Customer;
        TextTxt: Label '%1 %2', Comment = '%1 %2';
        Address_L: Text[50];
    begin
        // Kontakt von Webshop überprüfen und anlegen
        Clear(Contact_LT);
        if CheckContact(WebshopContact_PT) then begin
            Contact_LT.Init();
            Contact_LT."No." := '';
            Contact_LT.Insert(true);

            if WebshopContact_PT.contactHouseNo <> '' then
                Address_L := StrSubstNo(TextTxt, WebshopContact_PT.contactAddress, WebshopContact_PT.contactHouseNo)
            else
                Address_L := WebshopContact_PT.contactAddress;

            Contact_LT.Name := WebshopContact_PT.contactname;
            Contact_LT."Name 2" := WebshopContact_PT.contactName2;
            Contact_LT.Address := Address_L;
            Contact_LT."Address 2" := WebshopContact_PT.contactAddress2;
            Contact_LT.City := WebshopContact_PT.contactCity;
            Contact_LT."Phone No." := WebshopContact_PT.phoneNo;
            Contact_LT."Currency Code" := WebshopContact_PT."Currency Code";
            Contact_LT."Language Code" := WebshopContact_PT."Language Code";
            Contact_LT."Country/Region Code" := WebshopContact_PT."Country/Region Code";
            Contact_LT."Post Code" := WebshopContact_PT."Post Code";
            Contact_LT.County := WebshopContact_PT.contactCounty;
            Contact_LT."E-Mail" := WebshopContact_PT.contactEmail;
            Contact_LT."First Name" := WebshopContact_PT.firstName;
            Contact_LT.Surname := WebshopContact_PT.contactSurname;
            Contact_LT."Salutation Code" := WebshopContact_PT."Saluation Code";
            Contact_LT."Company Name" := WebshopContact_PT.companyName;
            Contact_LT.Type := Contact_LT.Type::"BET FN BE-Commerce";
            Contact_LT.Modify();

            if not FindCustomerFromContact(Contact_LT, Customer_LT) then begin
                Contact_LT.CreateCustomerFromTemplate(GetDefCustTemplCodeForWSChannel(WebshopContact_PT."Webshop Channel Code"));
                Contact_LT.Get(Contact_LT."No.");
                Customer_LT.Get(Contact_LT."BET FN Customer Number");
            end;

            /*BEDAV SF 15.02.16  Änderung kommen durch Shop --> Shop führend!
            //wenn im Nachgang Änderung direkt auf Customer gemacht werden sollte Kontakt geupdate werden
            Clear(CustContUpdate_LC);
            CustContUpdate_LC.OnModify(Customer_LT);
            */

            WebshopContact_PT."Customer No." := Customer_LT."No.";
            WebshopContact_PT."Contact No." := Contact_LT."No.";
            WebshopContact_PT."Contact Created" := true;
            WebshopContact_PT."Contact Processing Date" := WorkDate();
            WebshopContact_PT."Contact Processing Time" := Time();
            WebshopContact_PT.Modify();

            CreateUpdateWebshopContactLines(WebshopContact_PT);
            // zum Schluss archivieren
            ArchiveWebshopContact(WebshopContact_PT);

        end;
        exit(Contact_LT."No.");

    end;

    [Scope('OnPrem')]
    procedure UpdateWebshopContact(var WebshopContact_PT: Record "BET FN WS Contact"): Code[20]
    var
        Contact_LT: Record Contact;
        Customer_LT: Record Customer;
        CustomerTempl: Record "Customer Templ.";
        CustomerTemplMgt: Codeunit "Customer Templ. Mgt.";
        UpdateCustVendBank_LC: Codeunit "CustVendBank-Update";
        TextTxt: Label '%1 %2', Comment = '%1 %2';
        Address_L: Text[50];
    begin
        Clear(Contact_LT);
        if CheckContact(WebshopContact_PT) then begin

            if WebshopContact_PT.contactHouseNo <> '' then
                Address_L := StrSubstNo(TextTxt, WebshopContact_PT.contactAddress, WebshopContact_PT.contactHouseNo)
            else
                Address_L := WebshopContact_PT.contactAddress;

            Contact_LT.Get(WebshopContact_PT.contactNo);
            Contact_LT.Name := WebshopContact_PT.contactname;
            Contact_LT."Name 2" := WebshopContact_PT.contactName2;
            Contact_LT.Address := Address_L;
            Contact_LT."Address 2" := WebshopContact_PT.contactAddress2;
            Contact_LT.City := WebshopContact_PT.contactCity;
            Contact_LT."Phone No." := WebshopContact_PT.phoneNo;
            Contact_LT."Currency Code" := WebshopContact_PT."Currency Code";
            Contact_LT."Language Code" := WebshopContact_PT."Language Code";
            Contact_LT."Country/Region Code" := WebshopContact_PT."Country/Region Code";
            Contact_LT."Post Code" := WebshopContact_PT."Post Code";
            Contact_LT.County := WebshopContact_PT.contactCounty;
            Contact_LT."E-Mail" := WebshopContact_PT.contactEmail;
            Contact_LT."First Name" := WebshopContact_PT.firstName;
            Contact_LT.Surname := WebshopContact_PT.contactSurname;
            Contact_LT."Salutation Code" := WebshopContact_PT."Saluation Code";
            Contact_LT."Company Name" := WebshopContact_PT.companyName;
            Contact_LT.Type := Contact_LT.Type::"BET FN BE-Commerce";
            Contact_LT.Modify(true);

            //BEDAV SF 31.08.15...
            Clear(UpdateCustVendBank_LC);
            UpdateCustVendBank_LC.Run(Contact_LT);
            //...BEDAV SF 31.08.15

            if not FindCustomerFromContact(Contact_LT, Customer_LT) then begin
                // Kein Kunden gefunden, muss dieser angelegt werden!!!!
                // // beterna CLI 05.08.19...
                // // Contact_LT.SetNoMessage_FN(true);
                // Contact_LT.SetHideValidationDialog(true);
                // // ...beterna CLI 05.08.19
                CustomerTemplMgt.SelectCustomerTemplateFromContact(CustomerTempl, Contact_LT);
                Contact_LT.CreateCustomerFromTemplate(CustomerTempl.Code);
                // Contact_LT.CreateCustomer('');
                Contact_LT.Get(Contact_LT."No.");
                Customer_LT.Get(Contact_LT."BET FN Customer Number");
            end;

            /* BEDAV SF 15.02.16 Änderung kommen durch Shop --> Shop führend!
            //wenn im Nachgang Änderung direkt auf Customer gemacht werden sollte Kontakt geupdate werden
            Clear(CustContUpdate_LC);
            CustContUpdate_LC.OnModify(Customer_LT);
            */

            WebshopContact_PT."Customer No." := Customer_LT."No.";
            WebshopContact_PT."Contact Created" := true;
            WebshopContact_PT."Contact Modified" := true;
            WebshopContact_PT."Contact Processing Date" := WorkDate();
            WebshopContact_PT."Contact Processing Time" := Time();
            WebshopContact_PT.Modify();

            CreateUpdateWebshopContactLines(WebshopContact_PT);
            // zum Schluss archivieren
            ArchiveWebshopContact(WebshopContact_PT);

        end;
        exit(Contact_LT."No.");

    end;

    [Scope('OnPrem')]
    procedure CheckContact(var WebshopContact_PT: Record "BET FN WS Contact"): Boolean
    var
        Language_LT: Record Language;
        Salutation_LT: Record Salutation;
        Contact_LT: Record Contact;
        WebshopChannel_LT: Record "BET FN WS Channel";
        ChangingValuesNotAllowedErr: Label 'Changimg Values on Contact Card is not allowed.';
        MissingCustTemplateErr: Label 'Webshop Channel has no default customer template assigned.';
    begin
        // Überprüfen der Code Felder
        WebshopContact_PT."Has Error" := false;
        WebshopContact_PT.Warning := false;
        WebshopContact_PT."Error Text" := '';

        if not WebshopChannel_LT.Get(WebshopContact_PT.webshopChannel) then begin
            WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(webshopChannel), false);
            exit(false);
        end else
            WebshopContact_PT."Webshop Channel Code" := WebshopChannel_LT.Code;

        //BEDAV SF 27.04.15...
        if WebshopChannel_LT."Import deactivate" then begin
            WriteError(WebshopContact_PT, WebshopChannel_LT.FieldCaption("Import deactivate"), false);
            exit(false);
        end;
        //...BEDAV SF 27.04.15

        // Prüfung ob Update auf Debitor erlaubt ist und ob überhaupt was geändert wurde
        if not WebshopChannel_LT."Allow Contact Modification" then begin
            WriteError(WebshopContact_PT, ChangingValuesNotAllowedErr, false);
            exit(false);
        end;

        // Check customer template
        if WebshopChannel_LT."Customer Templ. Code" = '' then begin
            WriteError(WebshopContact_PT, MissingCustTemplateErr, false);
            exit(false);
        end;

        if not EvaluateCurrency(WebshopContact_PT.currencyCode, WebshopContact_PT."Currency Code") then begin
            WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(currencyCode), false);
            exit(false);
        end;

        if WebshopContact_PT.languageCode <> '' then
            if not Language_LT.Get(WebshopContact_PT.languageCode) then begin
                WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(languageCode), false);
                exit(false);
            end else
                WebshopContact_PT."Language Code" := WebshopContact_PT.languageCode;

        if not EvaluateCountry(WebshopContact_PT."Country/Region Code", WebshopContact_PT.iso_contactCountry, false) then begin
            WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(iso_contactCountry), false);
            exit(false);
        end;

        if WebshopContact_PT.contactname = '' then begin
            WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(contactname), false);
            exit(false);
        end;

        if WebshopContact_PT.contactAddress = '' then begin
            WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(contactAddress), false);
            exit(false);
        end;

        if WebshopContact_PT.contactCity = '' then begin
            WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(contactCity), false);
            exit(false);
        end;

        if WebshopContact_PT.postCode = '' then begin
            WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(postCode), false);
            exit(false);
        end else
            WebshopContact_PT."Post Code" := WebshopContact_PT.postCode;

        if WebshopContact_PT.contactSalutation <> '' then
            if not Salutation_LT.Get(WebshopContact_PT.contactSalutation) then begin
                WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(contactSalutation), false);
                exit(false);
            end else
                WebshopContact_PT."Saluation Code" := WebshopContact_PT.contactSalutation;

        if (StrLen(WebshopContact_PT.contactAddress) + StrLen(WebshopContact_PT.contactHouseNo) + 1 > MaxStrLen(Contact_LT.Address)) // da mit Leerzeichen zusammengesetzt wird
          or (StrLen(WebshopContact_PT.contactAddress) + StrLen(WebshopContact_PT.contactHouseNo) = 0)                               // leer
        then begin
            WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(contactAddress) + ' ' + WebshopContact_PT.FieldCaption(contactHouseNo), false);
            exit(false);
        end;

        if WebshopContact_PT.contactNo <> '' then
            if not Contact_LT.Get(WebshopContact_PT.contactNo) then begin
                WriteError(WebshopContact_PT, WebshopContact_PT.FieldCaption(contactNo), false);
                exit(false);
            end else
                WebshopContact_PT."Contact No." := WebshopContact_PT.contactNo;

        WebshopContact_PT.Modify();

        if not CheckContactLines(WebshopContact_PT) then
            exit(false);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure WriteError(var WebshopContact_PT: Record "BET FN WS Contact"; ErrorText_P: Text[1024]; Warning_P: Boolean)
    begin
        // Fehler schreiben
        if Warning_P then begin
            WebshopContact_PT."Has Error" := false;
            WebshopContact_PT.Warning := true;
        end else begin
            WebshopContact_PT."Has Error" := true;
            WebshopContact_PT.Warning := false;
        end;

        WebshopContact_PT."Error Text" := ErrorText_P;
        WebshopContact_PT."Contact Created" := Warning_P;
        WebshopContact_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure FindContactNo(var WebshopContact_PT: Record "BET FN WS Contact"): Boolean
    var
        Contact_LT: Record Contact;
    begin
        // Matching E-Mail Adresse --> Kontakt nr.
        if WebshopContact_PT.contactNo <> '' then
            exit(true)
        else begin
            Contact_LT.Reset();
            Contact_LT.SetCurrentKey("E-Mail");
            Contact_LT.SetRange("E-Mail", WebshopContact_PT.contactEmail);
            if Contact_LT.FindSet() then begin
                WebshopContact_PT.contactNo := Contact_LT."No.";
                exit(true);
            end else
                exit(false);
        end;
    end;

    [Scope('OnPrem')]
    procedure EvaluateCountry(var Country_P: Code[10]; Text_P: Text[30]; CheckBlocked_P: Boolean): Boolean
    var
        CountryRegion_LT: Record "Country/Region";
    begin
        // Behandlung von Ländercodes
        if Text_P = '' then
            exit(false);

        CountryRegion_LT.Reset();
        CountryRegion_LT.SetRange("ISO Code", Text_P);

        if not CountryRegion_LT.FindFirst() then
            exit(false);

        // bei Bedarf auf Sperrland prüfen
        //IF CheckBlocked_P AND CountryRegion_LT.Blocked then begin
        //  exit(false);
        //end;

        Country_P := CountryRegion_LT.Code;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure EvaluateCurrency(Currency_P: Text[30]; var CurrencyCode_P: Code[10]): Boolean
    var
        Currency_LT: Record Currency;
        GLSetup_LT: Record "General Ledger Setup";
    begin
        // Währung prüfen
        if not Currency_LT.Get(Currency_P) then begin
            GLSetup_LT.Get();

            // Mandantenwährung beachten
            if (GLSetup_LT."LCY Code" <> '') and (UpperCase(Currency_P) = GLSetup_LT."LCY Code") then
                CurrencyCode_P := ''
            else
                exit(false);
        end else
            CurrencyCode_P := UpperCase(Currency_P);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ArchiveWebshopContact(WebshopContact_PT: Record "BET FN WS Contact")
    var
        WebshopContactLine_LT: Record "BET FN WS Contact Line";
        WebshopContactArchive_LT: Record "BET FN WS Contact Archive";
        WebshopContactLineArchive_LT: Record "BET FN WS Contact Line Archive";
    begin
        // Webshopkontakte archivieren

        // Zeilen archivieren
        WebshopContactLine_LT.Reset();
        WebshopContactLine_LT.SetRange("Document No.", WebshopContact_PT."No.");

        if WebshopContactLine_LT.FindSet(false, false) then
            repeat
                WebshopContactLineArchive_LT.TransferFields(WebshopContactLine_LT);
                WebshopContactLineArchive_LT.Insert();
            until WebshopContactLine_LT.Next() = 0;

        // Store Order archivieren
        WebshopContactArchive_LT.TransferFields(WebshopContact_PT);
        WebshopContactArchive_LT.Insert(true);

        WebshopContact_PT.Find(); // Datensatz neu holen
        WebshopContact_PT.Delete(true);
    end;

    [Scope('OnPrem')]
    procedure ManuallyArchiveWebshopDocument(WebshopContact_PT: Record "BET FN WS Contact")
    var
        ArchiveWebshopContactQst: Label 'Do you want to Archive this Webshop Contact without Process.\Continue?';
        CancelledByUserErr: Label 'Canceled by User.';
        WebshopContactArchivedMsg: Label 'webshop Contact was archived.';
    begin
        WebshopContact_PT.TestField("Has Error", true);
        //WebshopDocumentHeader_LT.TestField(Skip,TRUE);
        if not Confirm(ArchiveWebshopContactQst, false) then
            Error(CancelledByUserErr);

        ArchiveWebshopContact(WebshopContact_PT);

        Message(WebshopContactArchivedMsg);
    end;

    [Scope('OnPrem')]
    procedure CheckContactLines(var WebshopContact_PT: Record "BET FN WS Contact"): Boolean
    var
        WebshopContactLine_LT: Record "BET FN WS Contact Line";
        TextTxt: Label '%1 %2', Comment = '%1 %2';
        NotImplementedErr: Label 'Not Implemented';
    begin

        WebshopContactLine_LT.Reset();
        WebshopContactLine_LT.SetRange("Document No.", WebshopContact_PT."No.");

        if WebshopContactLine_LT.FindSet(true, false) then
            repeat
                WebshopContactLine_LT."Has Error" := false;
                WebshopContactLine_LT."Error Text" := '';

                //Aktuell nur 0 Shipto und 1 Newsletter!

                //Prpfung Kontakt fand auf Kopf statt!
                //Prüfung auf Customer fand auf Kopf statt!
                if not Evaluate(WebshopContactLine_LT.Type, WebshopContactLine_LT.importtype) then begin
                    WriteErrorLine(WebshopContact_PT, WebshopContactLine_LT.FieldCaption(importtype), WebshopContactLine_LT, false);
                    exit(false);
                end;

                //Customer_LT.Get(WebshopContact_PT."Customer No.");
                WebshopContactLine_LT."Contact No." := WebshopContact_PT."Contact No.";
                //WebshopContactLine_LT."Customer No." := Customer_LT."No.";

                case WebshopContactLine_LT.Type of
                    //Ship to anlegen!
                    WebshopContactLine_LT.Type::"Ship To":
                        begin
                            if (StrLen(WebshopContactLine_LT.contactAddress + WebshopContactLine_LT.contactHouseNo) + 1) > MaxStrLen(WebshopContact_PT.contactAddress) then begin
                                WriteErrorLine(WebshopContact_PT, WebshopContactLine_LT.FieldCaption(contactHouseNo), WebshopContactLine_LT, false);
                                exit(false);
                            end;

                            WebshopContactLine_LT."Address 1" := StrSubstNo(TextTxt, WebshopContactLine_LT.contactAddress, WebshopContactLine_LT.contactHouseNo);

                            if StrLen(WebshopContactLine_LT.contactCity) > MaxStrLen(WebshopContact_PT.contactCity) then begin
                                WriteErrorLine(WebshopContact_PT, WebshopContactLine_LT.FieldCaption(contactCity), WebshopContactLine_LT, false);
                                exit(false);
                            end;


                            if not EvaluateCountry(
                                        WebshopContactLine_LT."Country/Region Code",
                                        WebshopContactLine_LT.iso_contactCountry,
                                        true) then begin
                                WriteError(WebshopContact_PT, WebshopContactLine_LT.FieldCaption(iso_contactCountry), false);
                                exit(false);
                            end;

                        end;

                    //Newsletter prüfung!
                    WebshopContactLine_LT.Type::Newsletter:
                        WriteError(WebshopContact_PT, NotImplementedErr, false);

                end;

                WebshopContactLine_LT.Success := true;
                WebshopContactLine_LT."Has Error" := false;
                WebshopContactLine_LT."Error Text" := '';
                WebshopContactLine_LT.Modify();
            until WebshopContactLine_LT.Next() = 0;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure WriteErrorLine(var WebshopContact_PT: Record "BET FN WS Contact"; ErrorText_P: Text[1024]; var WebshopContactLine_PT: Record "BET FN WS Contact Line"; Warning_P: Boolean)
    begin
        // Fehler in Zeile und Header übernehmen
        WriteError(WebshopContact_PT, ErrorText_P, Warning_P);

        if Warning_P then begin
            WebshopContactLine_PT."Has Error" := false;
            WebshopContactLine_PT.Warning := true;
        end else begin
            WebshopContactLine_PT."Has Error" := true;
            WebshopContactLine_PT.Warning := false;
        end;

        WebshopContactLine_PT."Error Text" := ErrorText_P;
        WebshopContactLine_PT.Success := Warning_P;
        WebshopContactLine_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CheckShippingAddress(var WebshopContactLine_PT: Record "BET FN WS Contact Line")
    var
        ShiptoAddress_LT: Record "Ship-to Address";
        CountryRegion_LT: Record "Country/Region";
        WebshopContact_LT: Record "BET FN WS Contact";
        ShipToCode_L: Code[10];
    begin
        // Lieferadresse anlegen oder aktualisieren
        Clear(ShiptoAddress_LT);
        WebshopContact_LT.Get(WebshopContactLine_PT."Document No.");


        // zunächst prüfen ob es die Lieferadresse bereits gibt
        // case-insensitive
        ShiptoAddress_LT.Reset();
        ShiptoAddress_LT.SetRange("Customer No.", WebshopContact_LT."Customer No.");
        if WebshopContactLine_PT.shiptoCode <> '' then
            ShiptoAddress_LT.SetRange(Code, WebshopContactLine_PT.shiptoCode)
        else begin
            ShiptoAddress_LT.SetFilter(Name, '%1', '@' + WebshopContactLine_PT.contactname);
            ShiptoAddress_LT.SetFilter("Name 2", '%1', '@' + WebshopContactLine_PT.contactName2);

            ShiptoAddress_LT.SetFilter("Post Code", '%1', '@' + WebshopContactLine_PT.postCode);
            ShiptoAddress_LT.SetFilter(City, '%1', '@' + WebshopContactLine_PT.contactCity);
            ShiptoAddress_LT.SetFilter("Country/Region Code", '%1', '@' + WebshopContactLine_PT."Country/Region Code");
            ShiptoAddress_LT.SetFilter(County, '%1', '@' + WebshopContactLine_PT.contactCounty);
            ShiptoAddress_LT.SetRange("Phone No.", WebshopContactLine_PT.phoneNo);
            ShiptoAddress_LT.SetFilter(Address, '%1', '@' + WebshopContactLine_PT."Address 1");
        end;

        if not ShiptoAddress_LT.Find('-') then begin
            // neue Adresse anlegen
            Clear(ShiptoAddress_LT);
            if WebshopContactLine_PT.shiptoCode <> '' then
                ShipToCode_L := WebshopContactLine_PT.shiptoCode
            else
                ShipToCode_L := GetNewShipToAddressCode(WebshopContact_LT."Customer No.");

            ShiptoAddress_LT.Code := ShipToCode_L;
            ShiptoAddress_LT."Customer No." := WebshopContact_LT."Customer No.";
            ShiptoAddress_LT.Name := WebshopContactLine_PT.contactname;
            ShiptoAddress_LT."Name 2" := WebshopContactLine_PT.contactName2;
            ShiptoAddress_LT."Post Code" := WebshopContactLine_PT.postCode;
            ShiptoAddress_LT.City := WebshopContactLine_PT.contactCity;
            ShiptoAddress_LT."Country/Region Code" := WebshopContactLine_PT."Country/Region Code";
            ShiptoAddress_LT.County := WebshopContactLine_PT.contactCounty;
            ShiptoAddress_LT."Phone No." := WebshopContactLine_PT.phoneNo;
            ShiptoAddress_LT."Address 2" := WebshopContactLine_PT.contactAddress2;
            ShiptoAddress_LT.Address := WebshopContactLine_PT."Address 1";
            CountryRegion_LT.Get(ShiptoAddress_LT."Country/Region Code");

            ShiptoAddress_LT.Insert();
        end else begin
            CountryRegion_LT.Get(ShiptoAddress_LT."Country/Region Code");  // muss existieren

            ShiptoAddress_LT.Modify();
        end;

        WebshopContactLine_PT."Ship to Code" := ShiptoAddress_LT.Code;
        WebshopContactLine_PT.Success := true;
        WebshopContactLine_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CreateUpdateWebshopContactLines(WebshopContact_PT: Record "BET FN WS Contact")
    var
        WebshopContactLine_LT: Record "BET FN WS Contact Line";
    begin
        WebshopContactLine_LT.Reset();
        WebshopContactLine_LT.SetRange("Document No.", WebshopContact_PT."No.");
        WebshopContactLine_LT.SetRange("Has Error", false);
        if WebshopContactLine_LT.FindSet(true, false) then
            repeat
                case WebshopContactLine_LT.Type of
                    WebshopContactLine_LT.Type::"Ship To":
                        CheckShippingAddress(WebshopContactLine_LT);
                end;
            until WebshopContactLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetNewShipToAddressCode(CustomerNo_P: Code[20]) ReturnCode_R: Code[10]
    var
        ShiptoAddress_LT: Record "Ship-to Address";
        ReturnCodeTxt: Label '001';
    begin
        // neuen Code für eine Lieferadresse erzeugen
        ShiptoAddress_LT.Reset();
        ShiptoAddress_LT.SetRange("Customer No.", CustomerNo_P);

        Clear(ReturnCode_R);

        if ShiptoAddress_LT.Find('+') then
            ReturnCode_R := IncStr(ShiptoAddress_LT.Code);

        if ReturnCode_R = '' then
            ReturnCode_R := ReturnCodeTxt;
    end;

    [Scope('OnPrem')]
    procedure FindCustomerFromContact(Contact_PT: Record Contact; var Customer_PT: Record Customer): Boolean
    var
        ContactBusinessRelation_LT: Record "Contact Business Relation";
    begin
        ContactBusinessRelation_LT.Reset();
        ContactBusinessRelation_LT.SetRange("Contact No.", Contact_PT."No.");
        ContactBusinessRelation_LT.SetFilter("No.", '<>%1', '');
        if ContactBusinessRelation_LT.FindFirst() and
           (ContactBusinessRelation_LT.Next() = 0)
        then begin
            Customer_PT.Get(ContactBusinessRelation_LT."No.");
            exit(true);
        end;

        exit(false);
    end;

    /// <summary>
    /// Get the default customer template code for a webshop channel.
    /// </summary>
    /// <param name="WSChannelCode">webshop channel code</param>
    /// <returns>default customer template code</returns>
    procedure GetDefCustTemplCodeForWSChannel(WSChannelCode: Code[20]): Code[20]
    var
        BETFNWSChannel: Record "BET FN WS Channel";
    begin
        if not BETFNWSChannel.Get(WSChannelCode) then
            exit('');

        exit(BETFNWSChannel."Customer Templ. Code");
    end;
}

