namespace BeTerna.Fashion.NoSeriesManagement;

using System.Environment;

page 5594893 "Company View"
{
    ApplicationArea = All;
    Caption = 'Companies';
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    PageType = List;
    SourceTable = Company;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Name; Rec.Name)
                {
                    ToolTip = 'The name of the company.';
                }
            }
        }
    }

    /// <summary>
    /// Applies the user's current page selection to the provided company record variable.
    /// </summary>
    /// <param name="Company">The company record variable that receives the selected filter.</param>
    procedure SetSelection(var Company: Record Company)
    begin
        CurrPage.SetSelectionFilter(Company);
    end;

}
