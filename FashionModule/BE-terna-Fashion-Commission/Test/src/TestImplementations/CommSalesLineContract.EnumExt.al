namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;

enumextension 91032 "Comm Sales Line Contract" extends CommissionSalesLineMgrType
{
    value(101; "Test Contract")
    {
        Caption = 'Test Contract';
        Implementation = ICommissionLineMgr = "Comm Contract Line Mgr";
    }
}