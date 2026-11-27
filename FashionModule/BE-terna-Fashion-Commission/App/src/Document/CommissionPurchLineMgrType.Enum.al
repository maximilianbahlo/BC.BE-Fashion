namespace BeTerna.Fashion.Commission.Document;

enum 5595099 CommissionPurchLineMgrType implements ICommissionLineMgr
{
    Extensible = true;
    Access = Public;
    Caption = 'Commission Purchase Line Mgr Type';

    DefaultImplementation = ICommissionLineMgr = PurchCommLineMgrDefault;
    UnknownValueImplementation = ICommissionLineMgr = PurchCommLineMgrDefault;

    value(0; "Purchase Default")
    {
        Caption = 'Purchase Default';
        Implementation = ICommissionLineMgr = PurchCommLineMgrDefault;
    }
}
