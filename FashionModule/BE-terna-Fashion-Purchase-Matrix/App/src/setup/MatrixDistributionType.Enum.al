namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
// 'Proposal,Packing Unit,Ranking,Shop Class'

enum 5618865 "Matrix Distribution Type" implements IMatrixDistribution 
{
    Access = Public;
    Extensible = true;
    Caption = 'Matrix Distribution Type';
    DefaultImplementation = IMatrixDistribution = MatrixDistributionDefaultImpl;
    UnknownValueImplementation = IMatrixDistribution = MatrixDistributionDefaultImpl;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
        Implementation = IMatrixDistribution = MatrixDistributionDefaultImpl;
    }

    value(1; "Weight (Location)") // Ranking
    {
        Caption = 'Weight (Location)';
        Implementation = IMatrixDistribution = DistributeByWeightImpl; 
    }
}