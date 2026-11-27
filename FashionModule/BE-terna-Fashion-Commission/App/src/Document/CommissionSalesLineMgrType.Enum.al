namespace BeTerna.Fashion.Commission.Document;

enum 5595101 CommissionSalesLineMgrType implements ICommissionLineMgr
{
    Extensible = true;
    Access = Public;
    Caption = 'Commission Sales Line Mgr Type';

    DefaultImplementation = ICommissionLineMgr = SalesCommLineMgrDefault;
    UnknownValueImplementation = ICommissionLineMgr = SalesCommLineMgrDefault;

    value(0; "Sales Default")
    {
        Caption = 'Sales Default';
        Implementation = ICommissionLineMgr = SalesCommLineMgrDefault;
    }
}
