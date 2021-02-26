/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
page 5079301 "BET FN Posting Code Selection"
{
    // BEDAV CLI 17.12.15 Fkt. GetSelectionFilterPostCode_FN, GetSelectionFilterCity_FN eingefügt
    // beterna CLI 05.03.19 Code-Isolierung: Variable SelectionFilterManagement_LC in Fkt. "GetSelectionFilterPostCode_FN" und"GetSelectionFilterCity_FN" geändert (COD46 -> COD5079425)

    ApplicationArea = Basic, Suite;
    Caption = 'Post Code Selection';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Post Code";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the postal code that is associated with a city.';
                }
                field(City; Rec.City)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the city linked to the postal code in the Code field.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the country/region of the address.';
                }
                field(County; Rec.County)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies a county name.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    [Scope('OnPrem')]
    procedure GetSelectionFilterPostCode_FN(): Text
    var
        PostCode_LT: Record "Post Code";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // Be-Fashion BEDAV CLI 17.12.15
        CurrPage.SetSelectionFilter(PostCode_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForPostCode_FN(PostCode_LT));
    end;

    [Scope('OnPrem')]
    procedure GetSelectionFilterCity_FN(): Text
    var
        PostCode_LT: Record "Post Code";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        // Be-Fashion BEDAV CLI 17.12.15
        CurrPage.SetSelectionFilter(PostCode_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForCity_FN(PostCode_LT));
    end;
}

