/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
report 5079461 "FASHION FREIER Report 1"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'FASHION FREIER Report 1';
    ProcessingOnly = true;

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

