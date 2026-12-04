/// <summary>
/// Gender values used by contact CRM data.
/// </summary>
namespace BeTerna.Fashion.CRM;
enum 5594062 "Gender"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; Female)
    {
        Caption = 'Female';
    }
    value(2; Male)
    {
        Caption = 'Male';
    }
    value(3; Diverse)
    {
        Caption = 'Diverse';
    }
}
