/// <summary>
/// [cronus-page-extensions]
/// Modules: [price-calculation]
/// </summary>
pageextension 5079262 "BET FN Purch Price Lists Ext" extends "Purchase Price Lists"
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
