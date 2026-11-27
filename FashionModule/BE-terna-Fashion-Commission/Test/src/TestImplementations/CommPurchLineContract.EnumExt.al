namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;

enumextension 91033 "Comm Purch Line Contract" extends CommissionPurchLineMgrType
{
    value(101; "Test Contract")
    {
        Caption = 'Test Contract';
        Implementation = ICommissionLineMgr = "Comm Contract Line Mgr";
    }
}