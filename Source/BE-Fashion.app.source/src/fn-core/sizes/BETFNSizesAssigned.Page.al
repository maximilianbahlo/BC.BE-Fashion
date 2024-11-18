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
    SourceTableView = sorting("Size Run", Sequence, Size);

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Print Size"; Rec."Print Size")
                {
                    ToolTip = 'Specifies the Size that is printed on reports.';
                    Visible = false;
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the sequence of the size in the size run.';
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

