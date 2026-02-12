/// <summary>
/// Extends the Cronus page "Bank Account Card".
/// Modules: [cronus-page-extensions]
/// </summary>
pageextension 5079271 "BET FN Bank Account List" extends "Bank Account List"
{
    actions
    {
        #region currency-planning
        addafter("PagePosPayEntries")
        {
            action("BET FN Currency Purchase")
            {
                Caption = 'Currency Purchase';
                Image = Currencies;
                RunObject = page "BET FN Currency Plan Purchase";
                RunPageLink = "No." = field("No.");
                ToolTip = 'Executes the Currency Purchase action.';
                ApplicationArea = all;
            }
        }
        #endregion currency-planning
    }
}

