/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
enum 5079237 "BET FN Package Scan Type"
{
    Extensible = true;
    Access = Public;

    value(0; Receive) { Caption = 'Receive'; }
    value(1; Claim) { Caption = 'Claim'; }
    value(2; "In-house Collect") { Caption = 'In-house Collect'; }
}