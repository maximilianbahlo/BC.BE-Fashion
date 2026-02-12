/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
enum 5079204 "BET FN Model Procedure Doc Typ"
{
    Extensible = true;
    Access = Public;
    AssignmentCompatibility = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37157 Removed due to Process Chain Otimization';
    ObsoleteTag = '26.0';

    value(0; Quote) { Caption = 'Quote'; }
    value(1; "Order") { Caption = 'Order'; }
    value(2; Invoice) { Caption = 'Invoice'; }
    value(3; "Credit Memo") { Caption = 'Credit Memo'; }
    value(4; "Blanket Order") { Caption = 'Blanket Order'; }
    value(5; "Return Order") { Caption = 'Return Order'; }
}
