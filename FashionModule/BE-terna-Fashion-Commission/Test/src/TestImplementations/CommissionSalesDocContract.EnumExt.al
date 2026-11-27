namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Settlement;

enumextension 91037 "Commission Sales Doc Contract" extends CommSalesDocumentMgrType
{
    value(101; "Test Contract")
    {
        Caption = 'Test Contract';
        Implementation = ICommissionDocumentMgr = "Comm Contract Document Mgr";
    }
}