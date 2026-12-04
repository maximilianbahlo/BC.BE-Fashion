/// <summary>
/// [crm]
/// Distinguishes the entries of "Title" between academic and noble titles.
/// </summary>
namespace BeTerna.Fashion.CRM;

enum 5079436 "Title Type"
{
    Extensible = true;
    Access = Public;

    value(0; "Academic Title")
    {
        Caption = 'Academic Title';
    }
    value(1; "Noble Title")
    {
        Caption = 'Noble Title';
    }
}
