interface "Fashion Demo Data Module"
{
    Access = Internal;

    procedure CreateSetupData();
    procedure CreateMasterData();
    procedure CreateTransactionalData();
    procedure CreateHistoricalData();
}