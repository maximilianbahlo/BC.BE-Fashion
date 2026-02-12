/// <summary>
/// [fn-core] [licensing]
/// Modules: 
/// </summary>
page 5079304 "BET FN BE-Fashion Contact"
{
    Caption = 'BE-terna Fashion Contact Information';
    PageType = NavigatePage;
    Extensible = true;
    Permissions = tabledata "Media Repository" = r,
                      tabledata "Media Resources" = r;

    layout
    {
        area(Content)
        {
            group(StandardBanner)
            {
                Caption = 'Standard Banner';
                Editable = false;
                Visible = TopBannerVisible;

                field(MediaResourcesStandard; this.MediaResourcesStandard."Media Reference")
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

                field(TestPeriod; this.TestPeriodLbl)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    ShowCaption = false;
                    Style = Strong;
                }
                field(Contact; this.ContactLbl)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    ShowCaption = false;
                }
                field(EmailAdress; this.EmailAdressLbl)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    begin
                        Hyperlink(this.EmailAdressMailToLbl);
                    end;
                }
                field(Url; this.UrlTxt)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    MultiLine = false;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    begin
                        Hyperlink(this.UrlTxt);
                    end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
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
        this.LoadTopBanners();
    end;

    var
        MediaRepositoryDone: Record "Media Repository";
        MediaRepositoryStandard: Record "Media Repository";
        MediaResourcesDone: Record "Media Resources";
        MediaResourcesStandard: Record "Media Resources";
        TopBannerVisible: Boolean;
        ContactLbl: Label 'Contact us by phone or email. We will reply to you within the next 2 working days.';
#pragma warning disable AA0240
        EmailAdressLbl: Label 'be-fashion-info@be-terna.com', Locked = true;
        EmailAdressMailToLbl: Label 'mailto:be-fashion-info@be-terna.com', Locked = true;
#pragma warning restore AA0240
        TestPeriodLbl: Label 'The test period has ended. Do you have questions or need more information?';
        UrlTxt: Label 'https://www.be-terna.com/de/industrien/fashion';

    local procedure LoadTopBanners();
    begin
        if this.MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', Format(CurrentClientType())) and
           this.MediaRepositoryDone.Get('AssistedSetupDone-NoText-400px.png', Format(CurrentClientType()))
        then
            if this.MediaResourcesStandard.Get(this.MediaRepositoryStandard."Media Resources Ref") and
               this.MediaResourcesDone.Get(this.MediaRepositoryDone."Media Resources Ref")
            then
                this.TopBannerVisible := this.MediaResourcesDone."Media Reference".HasValue();
    end;

}
