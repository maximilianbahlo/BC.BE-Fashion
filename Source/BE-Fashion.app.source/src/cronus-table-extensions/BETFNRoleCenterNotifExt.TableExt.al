/// <summary>
/// [cronus-table-extensions]
/// Modules: [licensing]
/// </summary>
tableextension 5079212 "BET FN Role Center Notif Ext" extends "Role Center Notifications"
{
    fields
    {
        #region [licensing]
        field(5079200; "BET FN Evaluation Notif State"; Option)
        {
            Caption = 'BE-Fashion Evaluation Notification State';
            OptionCaption = 'Disabled,Enabled,Clicked';
            OptionMembers = Disabled,Enabled,Clicked;
        }
        field(5079201; "BET FN Notification State"; Option)
        {
            Caption = 'BE-Fashion Buy Notification State';
            OptionCaption = 'Disabled,Enabled,Clicked';
            OptionMembers = Disabled,Enabled,Clicked;
        }
        #endregion [licensing]
    }
}
