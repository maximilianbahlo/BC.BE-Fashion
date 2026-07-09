namespace BeTerna.Fashion.NoSeriesManagement;

enum 5594891 "No. Series Prefix Sequence"
{
    Access = Public;
    Extensible = true;

    value(0; " ") { Caption = ' ', Locked = true; }
    value(1; "Prefix + Company + Year") { Caption = 'Prefix + Company + Year'; }
    value(2; "Prefix + Year + Company") { Caption = 'Prefix + Year + Company'; }
    value(3; "Company + Prefix + Year") { Caption = 'Company + Prefix + Year'; }
    value(4; "Company + Year + Prefix") { Caption = 'Company + Year + Prefix'; }
    value(5; "Year + Prefix + Company") { Caption = 'Year + Prefix + Company'; }
    value(6; "Year + Company + Prefix") { Caption = 'Year + Company + Prefix'; }
}
