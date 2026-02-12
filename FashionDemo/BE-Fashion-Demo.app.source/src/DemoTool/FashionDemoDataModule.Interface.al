namespace BeTerna.Fashion.Demo.Tool;

interface "Fashion Demo Data Module"
{
    Access = Internal;

    procedure CreateSetupData();
    procedure CreateMasterData();
    procedure CreateTransactionalData();
    procedure CreateHistoricalData();
}