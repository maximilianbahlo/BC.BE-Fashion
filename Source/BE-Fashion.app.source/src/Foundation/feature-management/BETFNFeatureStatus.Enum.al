/// <summary>
/// [feature-management]
/// </summary>
enum 5079265 "BET FN Feature Status"
{
    Extensible = true;
    Access = Public;

    value(0; Disabled)
    {
        Caption = 'Disabled';
    }
    value(1; Enabled)
    {
        Caption = 'Enabled';
    }
    value(2; Pending)
    {
        Caption = 'Pending Data Update';
    }
    value(3; Scheduled)
    {
        Caption = 'Scheduled Data Update';
    }
    value(4; Updating)
    {
        Caption = 'Updating Data';
    }
    value(5; Incomplete)
    {
        Caption = 'Incomplete Data Update';
    }
    value(6; Complete)
    {
        Caption = 'Completed Data Update';
    }
}