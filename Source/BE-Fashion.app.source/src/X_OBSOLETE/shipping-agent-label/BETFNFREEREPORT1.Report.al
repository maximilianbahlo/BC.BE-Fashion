/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
report 5079461 "BET FN FREE REPORT 1"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'FASHION FREIER Report 1';
    ProcessingOnly = true;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '24.5';

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";

            // trigger OnPreDataItem()
            // var
            //     Text001_L: Label 'Entries';
            //     Text002_L: Label 'Locations ';
            //     Text003_L: Label 'Vendors   ';
            //     Text004_L: Label 'Create OUT SLSRPT';
            // begin
            // end;
        }
    }
}

