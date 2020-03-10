page 5079407 "Contact Selector"
{
    Caption = 'Contact Selector';
    PageType = ListPlus;
    SourceTable = "Contact Selector";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(Control1)
            {
                ShowCaption = false;
                field("Customer No. Filter"; "Customer No. Filter")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Subform.Page.FilterungNo(GetFilter("Customer No. Filter"), ParaTallSmall_G, SearchCriterion_G);
                    end;
                }
                field("Name Filter"; "Name Filter")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Subform.Page.FilterName(GetFilter("Name Filter"), ParaTallSmall_G, SearchCriterion_G);
                    end;
                }
                field("First Name Filter"; "First Name Filter")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Subform.Page.FilterFirstName(GetFilter("First Name Filter"), ParaTallSmall_G, SearchCriterion_G);
                    end;
                }
                field("Post Code Filter"; "Post Code Filter")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Subform.Page.FilterPostCode(GetFilter("Post Code Filter"), ParaTallSmall_G, SearchCriterion_G);
                    end;
                }
                field("City Filter"; "City Filter")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Subform.Page.FilterCity(GetFilter("City Filter"), ParaTallSmall_G, SearchCriterion_G);
                    end;
                }
                field("Street Filter"; "Street Filter")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Subform.Page.FilterSteet(GetFilter("Street Filter"), ParaTallSmall_G, SearchCriterion_G);
                    end;
                }
                field("Country Filter"; "Country Filter")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Subform.Page.FilterCountry(GetFilter("Country Filter"), ParaTallSmall_G, SearchCriterion_G);
                    end;
                }
                field("Search Criterion"; SearchCriterion_G)
                {
                    Caption = 'Find &What';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';

                    trigger OnValidate()
                    begin
                        if SearchCriterion_G = SearchCriterion_G::"Teil des Feldinhaltes suchen" then
                            TeildesFeldinhaSearchCriterion();
                        if SearchCriterion_G = SearchCriterion_G::"Am Beginn des Feldes" then
                            AmBeginndesFeldSearchCriterion();
                        if SearchCriterion_G = SearchCriterion_G::"Nur ganzes Feld suchen" then
                            NurganzesFeldsuSearchCriterion();
                    end;
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    Caption = 'Match &Case';

                    trigger OnValidate()
                    begin
                        if RespectTallSmall_G then
                            ParaTallSmall_G := ''
                        else
                            ParaTallSmall_G := '@';
                        ResetHeader();
                        CurrPage.Subform.Page.FilterReset();
                    end;
                }
            }
            part(Subform; "Contact Selector Subform")
            {
                SubPageView = SORTING(Name, "First Name", City, "Post Code");
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Reset")
            {
                Caption = '&Reset';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Reset();
                    Count_G := CurrPage.Subform.Page.FilterReset();
                end;
            }
            action("&Card")
            {
                Caption = '&Card';
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CurrPage.Subform.Page.ShowCard();
                end;
            }
            action("&Create Customer No.")
            {
                Caption = '&Create Customer No.';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CustNo_G := CurrPage.Subform.Page.GetCustomer();
                    if CustNo_G = '' then begin
                        CurrPage.Subform.Page.RunCreateCustomer();
                        CustNo_G := CurrPage.Subform.Page.GetCustomer();
                    end;
                    if CustNo_G <> '' then begin
                        Customer_GT.SetRange("No.", CustNo_G);
                        if Customer_GT.Find('-') then
                            Page.RunModal(Page::"Customer Card", Customer_GT);
                    end;
                    CurrPage.Update();
                end;
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&New Contact")
                {
                    Caption = '&New Contact';

                    trigger OnAction()
                    
                    var
                        NameMissingErr: Label 'Name is missing.';
                        FirstNameMissingErr: Label 'First Name is missing.';
                        CityMissingErr: Label 'City is missing.';
                        PostCodeMissingErr: Label 'Post Code is missing.';
                        StreetMissingErr: Label 'Street is missing.';
                        AddressCreatedMsg: Label 'New Address % created.';
                    begin
                        if GetFilter("Name Filter") = '' then
                            Error(NameMissingErr);
                        if GetFilter("First Name Filter") = '' then
                            Error(FirstNameMissingErr);
                        if GetFilter("City Filter") = '' then
                            Error(CityMissingErr);
                        if GetFilter("Post Code Filter") = '' then
                            Error(PostCodeMissingErr);
                        if GetFilter("Street Filter") = '' then
                            Error(StreetMissingErr);

                        Contact_GT.Init();
                        Contact_GT.Insert(true);
                        Contact_GT.Surname := GetFilter("Name Filter");
                        Contact_GT."First Name" := GetFilter("First Name Filter");
                        Contact_GT.Validate(Name, DelChr(GetFilter("Name Filter") + ', ' + GetFilter("First Name Filter"), '>', ', '));
                        Contact_GT.Address := GetFilter("Street Filter");
                        Contact_GT.City := GetFilter("City Filter");
                        Contact_GT."Post Code" := GetFilter("Post Code Filter");
                        Contact_GT.Modify();

                        Message(AddressCreatedMsg);
                    end;
                }
                separator(Action14)
                {
                }
                action("New &Order")
                {
                    Caption = 'New &Order';

                    trigger OnAction()
                    begin
                        CustNo_G := CurrPage.Subform.Page.GetCustomer();

                        if CustNo_G = '' then begin
                            CurrPage.Subform.Page.RunCreateCustomer();
                            Contact_GT.Get(CurrPage.Subform.Page.GetContact());
                            CustNo_G := CurrPage.Subform.Page.GetCustomer();
                        end;
                        Commit();


                        Contact_GT.Get(CurrPage.Subform.Page.GetContact());
                        CustNo_G := Contact_GT."No.";
                        Clear(SalesHeader_GT);
                        SalesHeader_GT.Reset();
                        SalesHeader_GT.Init();
                        SalesHeader_GT."Document Type" := SalesHeader_GT."Document Type"::Order;
                        SalesHeader_GT.Insert(true);
                        Commit();
                        SalesHeader_GT.Validate(SalesHeader_GT."Sell-to Customer No.", Contact_GT."Customer No.");
                        SalesHeader_GT.Modify();
                        Commit();
                        Page.RunModal(Page::"Sales Order", SalesHeader_GT);
                        Commit();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        FashionSetup_GT.Get();

        Reset();
        Count_G := CurrPage.Subform.Page.FilterReset();

        SearchCriterion_G := 1;
        RespectTallSmall_G := false;
        ParaTallSmall_G := '@';
    end;

    var
        Customer_GT: Record Customer;
        SalesHeader_GT: Record "Sales Header";
        Contact_GT: Record Contact;
        FashionSetup_GT: Record "Fashion Setup";
        Count_G: Integer;
        SearchCriterion_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";
        RespectTallSmall_G: Boolean;
        ParaTallSmall_G: Code[1];
        CustNo_G: Code[20];

    [Scope('OnPrem')]
    procedure ResetHeader()
    begin
        Reset();
    end;

    local procedure NurganzesFeldsuSearchCriterion()
    begin
        ResetHeader();
        CurrPage.Subform.Page.FilterReset();
    end;

    local procedure AmBeginndesFeldSearchCriterion()
    begin
        ResetHeader();
        CurrPage.Subform.Page.FilterReset();
    end;

    local procedure TeildesFeldinhaSearchCriterion()
    begin
        ResetHeader();
        CurrPage.Subform.Page.FilterReset();
    end;
}

