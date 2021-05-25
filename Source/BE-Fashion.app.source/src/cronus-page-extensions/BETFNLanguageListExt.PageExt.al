/// <summary>
/// [cronus-page-extensions]
/// Modules: [be-commerce]
/// </summary>
pageextension 5079263 "BET FN Language List" extends Languages
{
    layout
    {
        addafter("Windows Language Name")
        {
            #region [be-commerce]
            field("BET FN WS Description Language"; rec."BET FN WS Description Language")
            {
                ToolTip = 'Specifies the Webshop Description Language.';
                ApplicationArea = All;
            }
            #endregion [be-commerce]
        }
    }
}
