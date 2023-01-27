/// <summary>
/// [fn-core] [licensing]
/// Modules: 
/// </summary>
page 5079304 "BET FN BE-Fashion Contact"
{
    Caption = 'BE-Fashion Contact Information';
    PageType = NavigatePage;

    layout
    {
        area(content)
        {
            group(Control11)
            {
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'group will be removed in future updates';
                ObsoleteTag = '21.3';
            }
            group(StandardBanner)
            {
                Caption = 'Standard Banner';
                Editable = false;
                Visible = TopBannerVisible;

                field(MediaResourcesStandard; MediaResourcesStandard."Media Reference")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
            }
            group("Contact Information")
            {
                Editable = false;
                ShowCaption = false;

                field(TestPeriod; TestPeriodLbl)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    ShowCaption = false;
                    Style = Strong;
                }
                field(Contact; ContactLbl)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    ShowCaption = false;
                }
                field(EmailAdress; EmailAdressLbl)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    begin
                        HyperLink(EmailAdressMailToLbl);
                    end;
                }
                field(Url; UrlTxt)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    MultiLine = false;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    begin
                        HyperLink(UrlTxt);
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ActionNext)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'OK';
                Image = Confirm;
                InFooterBar = true;

                trigger OnAction()
                begin
                    CurrPage.Close();
                end;
            }
        }
    }

    trigger OnInit();
    begin
        LoadTopBanners();
    end;

    var
        MediaRepositoryDone: Record "Media Repository";
        MediaRepositoryStandard: Record "Media Repository";
        MediaResourcesDone: Record "Media Resources";
        MediaResourcesStandard: Record "Media Resources";
        PhoneNoLbl: Label '+49 34297 648 0';
        EmailAdressLbl: Label 'be-fashion-info@be-terna.com';
        EmailAdressMailToLbl: Label 'mailto:be-fashion-info@be-terna.com';
        UrlTxt: Label 'https://www.be-terna.com/de/industrien/fashion';
        TestPeriodLbl: Label 'The test period has ended. Do you have questions or need more information?';
        ContactLbl: Label 'Contact us by phone or email. We will reply to you within the next 2 working days.';
        TopBannerVisible: Boolean;

    local procedure LoadTopBanners();
    begin
        if MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', FORMAT(CurrentClientType())) AND
           MediaRepositoryDone.Get('AssistedSetupDone-NoText-400px.png', FORMAT(CurrentClientType()))
        then
            if MediaResourcesStandard.Get(MediaRepositoryStandard."Media Resources Ref") AND
               MediaResourcesDone.Get(MediaRepositoryDone."Media Resources Ref")
            then
                TopBannerVisible := MediaResourcesDone."Media Reference".HasValue();
    end;

}
