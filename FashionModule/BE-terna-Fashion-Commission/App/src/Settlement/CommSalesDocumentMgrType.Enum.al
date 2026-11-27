namespace BeTerna.Fashion.Commission.Settlement;

enum 5595135 CommSalesDocumentMgrType implements ICommissionDocumentMgr
{
    Extensible = true;
    Access = Public;
    Caption = 'Commission Sales Document Mgr Type';

    DefaultImplementation = ICommissionDocumentMgr = SalesCommDocumentMgrDef;
    UnknownValueImplementation = ICommissionDocumentMgr = SalesCommDocumentMgrDef;

    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = ICommissionDocumentMgr = SalesCommDocumentMgrDef;
    }
}