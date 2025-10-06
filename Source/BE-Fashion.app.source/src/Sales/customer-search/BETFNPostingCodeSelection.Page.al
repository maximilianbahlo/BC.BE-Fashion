/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
page 5079301 "BET FN Posting Code Selection"
{

    ApplicationArea = Basic, Suite;
    Caption = 'Post Code Selection';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Post Code";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "Post Code" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the postal code that is associated with a city.';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the city linked to the postal code in the Code field.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
                }
                field(County; Rec.County)
                {
                    ToolTip = 'Specifies a county name.';
                }
            }
        }
        area(FactBoxes)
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

    procedure GetSelectionFilterPostCode_FN(): Text
    var
        PostCode_LT: Record "Post Code";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(PostCode_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForPostCode_FN(PostCode_LT));
    end;

    procedure GetSelectionFilterCity_FN(): Text
    var
        PostCode_LT: Record "Post Code";
        SelectionFilterManagement_LC: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(PostCode_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilterForCity_FN(PostCode_LT));
    end;
}

