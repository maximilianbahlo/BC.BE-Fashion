/// <summary>
/// [pullback]
/// </summary>
report 5594100 "BET FN Pull Back Get Item Col."
{
    UsageCategory = None;
    Caption = 'Pull Back Get Item Colour';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r;

    dataset
    {
        dataitem("BET FN Colours Assigned"; "BET FN Colours Assigned")
        {
            RequestFilterFields = "Item No.", "Colour Code";

            trigger OnAfterGetRecord()
            begin
                CurrReport.Break();
            end;
        }
    }

    procedure GetItemColourFilter(var ColoursAssigned_PT: Record "BET FN Colours Assigned")
    begin
        Clear(ColoursAssigned_PT);
        ColoursAssigned_PT.CopyFilters("BET FN Colours Assigned");
    end;
}

