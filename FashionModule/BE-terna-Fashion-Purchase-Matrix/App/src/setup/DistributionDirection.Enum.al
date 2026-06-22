namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

enum 5618862 "Distribution Direction"
{
    Caption = 'Distribution Direction';
    Extensible = true;
    Access = Public;

    value(0; " ") { Caption = ' ', Locked = true; }
    value(1; "Top Down") { Caption = 'Top Down'; }
    value(2; "Bottom Up") { Caption = 'Bottom Up'; }
}
