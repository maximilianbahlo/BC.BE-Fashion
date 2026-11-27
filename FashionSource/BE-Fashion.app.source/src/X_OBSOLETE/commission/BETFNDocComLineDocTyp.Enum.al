/// <summary>
/// [commission]
/// Modules: 
/// </summary>
enum 5079200 "BET FN Doc Com Line Doc Typ"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    Extensible = true;
    Access = Public;
    AssignmentCompatibility = true;

    value(0; Quote) { Caption = 'Quote'; }
    value(1; "Order") { Caption = 'Order'; }
    value(2; Invoice) { Caption = 'Invoice'; }
    value(3; "Credit Memo") { Caption = 'Credit Memo'; }
    value(4; "Blanket Order") { Caption = 'Blanket Order'; }
    value(5; "Return Order") { Caption = 'Return Order'; }
}
