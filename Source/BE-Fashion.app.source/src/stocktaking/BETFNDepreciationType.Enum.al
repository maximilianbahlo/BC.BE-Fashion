/// <summary>
/// Defines available Depreciation Types.
/// 
/// Modules: [stocktaking]
/// </summary>
enum 5079220 "BET FN Depreciation Type"
{
    Extensible = true;
    Access = Public;

    value(0; Season)
    {
        Caption = 'Season';
    }

    value(1; "Age Group")
    {
        Caption = 'Age Group';
    }
}
