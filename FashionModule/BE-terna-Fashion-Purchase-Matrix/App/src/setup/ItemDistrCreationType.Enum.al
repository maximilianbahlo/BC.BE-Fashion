namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

enum 5618867 "Item Distr. Creation Type" implements IFillDistributionFromMatrix, ICreateMatrixData
{
    Caption = 'Item Distribution Creation Type';
    Extensible = true;
    DefaultImplementation = IFillDistributionFromMatrix = FillDistFromMatrixDefImpl, ICreateMatrixData = CreateMatrixDataDefaultImpl;
    UnknownValueImplementation = IFillDistributionFromMatrix = FillDistFromMatrixDefImpl, ICreateMatrixData = CreateMatrixDataDefaultImpl;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
        Implementation = IFillDistributionFromMatrix = FillDistFromMatrixDefImpl, ICreateMatrixData = CreateMatrixDataDefaultImpl;
    }

    value(1; "Item Size")
    {
        Caption = 'Item Size';
        Implementation = IFillDistributionFromMatrix = FillDistFromMatrixItemSizeImpl, ICreateMatrixData = CreateMatrixDataItemSizeImpl;
    }

    value(2; "Item Lot")
    {
        Caption = 'Item Lot';
        Implementation = IFillDistributionFromMatrix = FillDistFromMatrixItemLotImpl, ICreateMatrixData = CreateMatrixDataItemLotImpl;
    }
}
