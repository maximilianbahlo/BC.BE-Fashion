namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

enum 5618866 "Purch Matrix Reset Type" implements IPurchMatrixReset
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = IPurchMatrixReset = PurchMatrixResetImpl;
    UnknownValueImplementation = IPurchMatrixReset = PurchMatrixResetImpl;

    value(0; "BE Fashion")
    {
        Caption = 'BE Fashion';
        Implementation = IPurchMatrixReset = PurchMatrixResetImpl;
    }
}