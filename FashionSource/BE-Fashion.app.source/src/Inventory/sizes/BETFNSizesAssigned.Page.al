/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079208 "BET FN Sizes Assigned"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Sizes Assigned';
    DataCaptionFields = "Size Run";
    PageType = List;
    SourceTable = "BET FN Sizes Assigned";
    SourceTableView = sorting("Size Run", Sequence, Size);
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; Rec."Size Run")
                {
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                }
                field("Print Size"; Rec."Print Size")
                {
                    Visible = false;
                }
                field(Sequence; Rec.Sequence)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1117300000; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

