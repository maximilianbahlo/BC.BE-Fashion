/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079200 "BET FN Language Ext" extends Language
{
    fields
    {
        #region [be-commerce]
        field(5407541; "BET FN WS Description Language"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Description Language';
            ObsoleteState = Pending;
            ObsoleteReason = 'Moved to BE-Commerce';
            ObsoleteTag = 'Isolation BE-Commerce 15913';
        }
        #endregion
    }
}
