namespace BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;

enum 5618868 "Purch Matrix Source Type" implements IPurchMatrixSourceType
{
    Caption = 'Purchase Matrix Source Type';
    DefaultImplementation = IPurchMatrixSourceType = PurchMatrixSourceTypeDefImpl;
    UnknownValueImplementation = IPurchMatrixSourceType = PurchMatrixSourceTypeDefImpl;
    Access = Public;
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
        Implementation = IPurchMatrixSourceType = PurchMatrixSourceTypeDefImpl;
    }
    value(1; "Purchase Header")
    {
        Caption = 'Purchase Header';
        Implementation = IPurchMatrixSourceType = T38PurchMatrixSourceType;
    }
    value(2; "Purchase Line")
    {
        Caption = 'Purchase Line';
        Implementation = IPurchMatrixSourceType = T39PurchMatrixSourceType;
    }
    value(3; "Purchase Matrix Header")
    {
        Caption = 'Purchase Matrix Header';
        Implementation = IPurchMatrixSourceType = T5618869PurchMatrixSourceType;
    }
    value(4; "Purchase Matrix Line")
    {
        Caption = 'Purchase Matrix Header';
        Implementation = IPurchMatrixSourceType = T5618870PurchMatrixSourceType;
    }
    value(5; "Purchase Matrix Entry")
    {
        Caption = 'Purchase Matrix Entry';
        Implementation = IPurchMatrixSourceType = T5618871PurchMatrixSourceType;
    }
}
