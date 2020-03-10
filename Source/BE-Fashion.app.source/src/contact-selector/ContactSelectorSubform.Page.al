page 5079408 "Contact Selector Subform"
{
    // beterna CLI 05.08.19 Funktionsaufruf in Fkt. RunCreateCustomer angepasst

    Caption = 'Lines';
    Editable = false;
    ModifyAllowed = true;
    PageType = ListPart;
    SourceTable = Contact;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Type; Type)
                {
                }
                field(Name; Name)
                {
                }
                field(Surname; Surname)
                {
                    Visible = false;
                }
                field("First Name"; "First Name")
                {
                    Visible = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field(Address; Address)
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
        TextParam_G: Text[30];

    [Scope('OnPrem')]
    procedure FilterReset(): Integer
    begin
        Reset();
        CurrPage.Update(false);
        exit(Count());
    end;

    [Scope('OnPrem')]
    procedure FilterName(FilterText_P: Text[80]; ParameterTall_P: Code[1]; SearchOption_P: Option): Integer
    begin
        TextParam_G := FilterText_P;

        if TextParam_G = '' then
            SetRange(Name)
        else begin
            if GetFilters() = '' then
                SetCurrentKey(Name, "First Name", City, "Post Code", Address);
            case SearchOption_P of
                0:
                    TextParam_G := ParameterTall_P + TextParam_G;
                1:
                    TextParam_G := ParameterTall_P + TextParam_G + '*';
                2:
                    TextParam_G := ParameterTall_P + '*' + TextParam_G + '*';
            end;
            SetFilter(Name, TextParam_G);
        end;

        if GetFilters() = '' then
            FilterReset();

        CurrPage.Update(false);
        exit(Count());
    end;

    [Scope('OnPrem')]
    procedure FilterFirstName(FilterText_P: Text[80]; ParameterTall_P: Code[1]; SearchOption_P: Option): Integer
    begin
        TextParam_G := FilterText_P;

        if TextParam_G = '' then
            SetRange("First Name")
        else begin
            if (GetFilters() = '') then
                SetCurrentKey("First Name");
            case SearchOption_P of
                0:
                    TextParam_G := ParameterTall_P + TextParam_G;
                1:
                    TextParam_G := ParameterTall_P + TextParam_G + '*';
                2:
                    TextParam_G := ParameterTall_P + '*' + TextParam_G + '*';
            end;
            SetFilter("First Name", TextParam_G);
        end;

        if (GetFilters() = '') then
            FilterReset();

        CurrPage.Update(false);
        exit(Count());
    end;

    [Scope('OnPrem')]
    procedure FilterCity(FilterText_P: Text[80]; ParameterTall_P: Code[1]; SearchOption_P: Option): Integer
    begin
        TextParam_G := FilterText_P;

        if TextParam_G = '' then
            SetRange(City)
        else begin
            if GetFilters() = '' then
                SetCurrentKey(City);
            case SearchOption_P of
                0:
                    TextParam_G := ParameterTall_P + TextParam_G;
                1:
                    TextParam_G := ParameterTall_P + TextParam_G + '*';
                2:
                    TextParam_G := ParameterTall_P + '*' + TextParam_G + '*';
            end;
            SetFilter(City, TextParam_G);
        end;

        if (GetFilters() = '') then
            FilterReset();

        CurrPage.Update(false);
        exit(Count());
    end;

    [Scope('OnPrem')]
    procedure FilterPostCode(FilterText_P: Text[80]; ParameterTall_P: Code[1]; SearchOption_P: Option): Integer
    begin
        TextParam_G := FilterText_P;

        if TextParam_G = '' then
            SetRange("Post Code")
        else begin
            if GetFilters() = '' then
                SetCurrentKey("Post Code");
            case SearchOption_P of
                0:
                    TextParam_G := ParameterTall_P + TextParam_G;
                1:
                    TextParam_G := ParameterTall_P + TextParam_G + '*';
                2:
                    TextParam_G := ParameterTall_P + '*' + TextParam_G + '*';
            end;
            SetFilter("Post Code", TextParam_G);
        end;
        if (GetFilters() = '') then
            FilterReset();

        CurrPage.Update(false);
        exit(Count());
    end;

    [Scope('OnPrem')]
    procedure FilterSteet(FilterText_P: Text[80]; ParameterTall_P: Code[1]; SearchOption_P: Option): Integer
    begin
        TextParam_G := FilterText_P;

        if TextParam_G = '' then
            SetRange(Address)
        else begin
            if GetFilters() = '' then
                SetCurrentKey(Address);
            case SearchOption_P of
                0:
                    TextParam_G := ParameterTall_P + TextParam_G;
                1:
                    TextParam_G := ParameterTall_P + TextParam_G + '*';
                2:
                    TextParam_G := ParameterTall_P + '*' + TextParam_G + '*';
            end;
            SetFilter(Address, TextParam_G);
        end;
        if (GetFilters() = '') then
            FilterReset();

        CurrPage.Update(false);
        exit(Count());
    end;

    [Scope('OnPrem')]
    procedure FilterungNo(FilterText_P: Text[80]; ParameterTall_P: Code[1]; SearchOption_P: Option): Integer
    begin
        TextParam_G := FilterText_P;

        case SearchOption_P of
            0:
                TextParam_G := ParameterTall_P + TextParam_G;
            1:
                TextParam_G := ParameterTall_P + TextParam_G + '*';
            2:
                TextParam_G := ParameterTall_P + '*' + TextParam_G + '*';
        end;

        SetFilter("No.", TextParam_G);
        CurrPage.Update(false);
        exit(Count());
    end;

    [Scope('OnPrem')]
    procedure FilterCountry(FilterText_P: Text[80]; ParameterTall_P: Code[1]; SearchOption_P: Option): Integer
    begin
        TextParam_G := FilterText_P;

        if TextParam_G = '' then
            SetRange("Country/Region Code")
        else begin
            if GetFilters() = '' then
                SetCurrentKey("Country/Region Code");
            case SearchOption_P of
                0:
                    TextParam_G := ParameterTall_P + TextParam_G;
                1:
                    TextParam_G := ParameterTall_P + TextParam_G + '*';
                2:
                    TextParam_G := ParameterTall_P + '*' + TextParam_G + '*';
            end;
            SetFilter("Country/Region Code", TextParam_G);
        end;
        if (GetFilters() = '') then
            FilterReset();

        CurrPage.Update(false);
        exit(Count());
    end;

    [Scope('OnPrem')]
    procedure GetCustomer(): Code[10]
    begin
        exit("Customer No.");
    end;

    [Scope('OnPrem')]
    procedure GetContact(): Code[20]
    begin
        exit("No.");
    end;

    [Scope('OnPrem')]
    procedure ShowCard()
    begin
        Page.RunModal(Page::"Contact Card", Rec);
    end;

    [Scope('OnPrem')]
    procedure RunCreateCustomer()
    var
        Contact_LT: Record Contact;
        CustTemplate_LT: Record "Customer Template";
        CompInfo_LT: Record "Company Information";
        TempCountryCode_L: Code[10];
        TempTemplCustCode_L: Code[10];
    begin
        if "Customer No." <> '' then
            exit
        else begin
            Clear(TempTemplCustCode_L);
            TempCountryCode_L := "Country/Region Code";
            if TempCountryCode_L = '' then begin
                CompInfo_LT.Get();
                TempCountryCode_L := CompInfo_LT."Country/Region Code";
            end;
            if TempCountryCode_L <> '' then begin
                CustTemplate_LT.Reset();
                CustTemplate_LT.SetRange("Country/Region Code", TempCountryCode_L);
                if CustTemplate_LT.Find('-') and
                   (CustTemplate_LT.Count() = 1)
                then
                    TempTemplCustCode_L := CustTemplate_LT.Code
                else
                    if Page.RunModal(0, CustTemplate_LT) = Action::LookupOK then
                        TempTemplCustCode_L := CustTemplate_LT.Code

            end;
            Contact_LT.Get("No.");
            // beterna CLI 05.08.19...
            // Contact_LT.SetNoMessage_FN(TRUE);
            Contact_LT.SetHideValidationDialog(true);
            // ...beterna CLI 05.08.19
            Contact_LT.CreateCustomer(TempTemplCustCode_L);
            Commit();
        end;
        CurrPage.Update(false);
    end;
}

