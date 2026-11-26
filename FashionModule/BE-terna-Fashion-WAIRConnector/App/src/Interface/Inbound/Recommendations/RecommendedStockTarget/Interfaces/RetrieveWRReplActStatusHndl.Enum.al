namespace BeTerna.Fashion.WAIRConnector;

enum 5241096 "Retrieve WR ReplActStatus Hndl" implements "IRetrieve WR ReplActStats Hndl"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "IRetrieve WR ReplActStats Hndl" = "Retrieve WR Replenish. Status";

    value(0; "Default")
    {
        Caption = 'Default';
        Implementation = "IRetrieve WR ReplActStats Hndl" = "Retrieve WR Replenish. Status";
    }
}