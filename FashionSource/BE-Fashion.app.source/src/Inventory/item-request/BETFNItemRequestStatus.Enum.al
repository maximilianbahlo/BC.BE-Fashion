/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
enum 5079236 "BET FN Item Request Status"
{
    Access = Public;
    Extensible = true;
    AssignmentCompatibility = true;

    value(0; Open) { Caption = 'Open'; }
    value(1; Released) { Caption = 'Released'; }
    value(3; Finished) { Caption = 'Finished'; }
}