/// <summary>
/// [feature-management]
/// </summary>
enum 5079265 "BET FN Feature Status"
{
    Extensible = true;
    Access = Public;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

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