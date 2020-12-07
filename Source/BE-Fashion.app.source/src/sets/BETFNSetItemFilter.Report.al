/// <summary>
/// [sets]
/// Modules: 
/// </summary>
report 5079300 "BET FN Set Item Filter"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Set Item Filter';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No. 2", "Item Category Code", "BET FN Main Waregroup", "BET FN Season", "BET FN Collection";
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CurrReport.Break();
    end;

    [Scope('OnPrem')]
    procedure GetItemFilters(var Item_PT: Record Item)
    begin
        Item_PT.CopyFilters(Item);
    end;
}

