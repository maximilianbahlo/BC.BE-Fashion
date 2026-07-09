namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// WR Recommendations Status Enum represents the different statuses when the WR Recommendations are imported into the system.
/// </summary>
enum 5241086 "WR Recommendations Status"
{
    Caption = 'WR Recommendations Status';
    Access = Public;
    Extensible = true;

    value(0; "Pending")
    {
        Caption = 'Pending';
    }
    value(1; "Checked")
    {
        Caption = 'Checked';
    }
    value(2; "Processed")
    {
        Caption = 'Processed';
    }
    value(3; "Abandoned")
    {
        Caption = 'Abandoned';
    }
}