/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079208 "BET FN Sizes Assigned"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sizes Assigned';
    DataCaptionFields = "Size Run";
    PageType = List;
    SourceTable = "BET FN Sizes Assigned";
    SourceTableView = SORTING("Size Run", Sequence, Size);

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Print Size"; Rec."Print Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size that is printed on reports.';
                    Visible = false;
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sequence of the size in the size run.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1117300000; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();

        CurrPage.Editable(not CurrPage.LookupMode());
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

