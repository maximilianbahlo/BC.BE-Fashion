/// <summary>
/// [cronus-page-extensions]
/// Modules: [price-calculation]
/// </summary>
pageextension 5079261 "BET FN Sales Price Lists Ext" extends "Sales Price Lists"
{
    layout
    {
        #region [price-calculation]
        modify("Code")
        {
            Visible = true;
        }
        #endregion [price-calculation]
    }
}
