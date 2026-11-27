namespace BeTerna.Fashion.Commission.Settlement;

enum 5595136 CommPurchDocumentMgrType implements ICommissionDocumentMgr
{
    Extensible = true;
    Access = Public;
    Caption = 'Commission Purchase Document Mgr Type';

    DefaultImplementation = ICommissionDocumentMgr = PurchCommDocumentMgrDef;
    UnknownValueImplementation = ICommissionDocumentMgr = PurchCommDocumentMgrDef;

    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = ICommissionDocumentMgr = PurchCommDocumentMgrDef;
    }
}