/// <summary>
/// 
/// Modules: [storemanager]
/// </summary>
page 5232590 "BET FN Mobile Storemanager RC"
{
    PageType = RoleCenter;
    UsageCategory = None;
    PromotedActionCategories = 'New,Process,Report,Release,Posting,Print,Navigate,Archive';

    layout
    {
        area(RoleCenter)
        {
            part("O365 Activities"; "BET FN Mobile Storemngr Activs")
            {
                ApplicationArea = All;
            }
            part("Help And Chart Wrapper"; "Help And Chart Wrapper")
            {
                ApplicationArea = All;
                AccessByPermission = TableData "Acc. Schedule Name" = R;
                Caption = 'Key Performance Indicators';
            }
            part("Power BI Report Spinner Part"; "Power BI Report Spinner Part")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        area(Embedding)
        {
            action("Item Requests")
            {
                ApplicationArea = All;
                Caption = 'Item Requests';
                ToolTip = 'Opens the item request list.';
                RunObject = Page "BET FN Item Requests";
                RunPageMode = Edit;
            }
        }
    }
}