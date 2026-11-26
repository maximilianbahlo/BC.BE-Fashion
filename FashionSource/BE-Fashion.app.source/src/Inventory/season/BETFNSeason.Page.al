/// <summary>
/// [fn-core]
/// Modules:  [inventory-valuation]
/// </summary>
page 5079230 "BET FN Season"
{

    ApplicationArea = All;
    Caption = 'Season';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Season";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Season" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                }
                field("Season To Compare"; Rec."Season To Compare")
                {
                }
                field("Season Type Enum"; Rec."SeasonType")
                {
                }
#pragma warning disable AL0432
                field("Season Type"; Rec."Season Type")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '28.4';
                    ObsoleteReason = 'Replaced by field Season Type Enum. Use Season Type Enum instead.';
                }
#pragma warning restore AL0432
                field("Starting Date"; Rec."Starting Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                #region [inventory-valuation]
                field(AgingSequence; Rec."Aging Sequence")
                {
                }
                #endregion [inventory-valuation]
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Season Colours")
            {
                Caption = 'Season Colours';
                ToolTip = 'View the season colours for the selected season.';
                Image = Category;
                RunObject = page "BET FN Season Colours";
                RunPageLink = "Season Code" = field(Code);
                RunPageMode = View;
                RunPageView = sorting("Item No.", "Colour Code", "Season Code");
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        if CurrPage.LookupMode() then
            CurrPage.Editable(false);
    end;

    /// <summary>
    /// GetSelectionFilter_FN.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter_FN(): Text
    var
        BETFNSeason: Record "BET FN Season";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNSeason);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNSeason, BETFNSeason.FieldNo(Code)));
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
