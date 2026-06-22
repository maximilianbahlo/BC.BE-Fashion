namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

page 5618868 "Purchase Order Matrix Lines"
{
    Caption = 'Select Locations';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Purch Matrix Line";
    SourceTableTemporary = true;
    SourceTableView = where("Line Type" = const(Location));
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Repeater)
            {
                field("Line Type"; Rec."Line Type")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Location Name"; Rec."Location Name")
                {
                }
            }
        }
    }

    /// <summary>
    /// Sets the data for the purchase matrix lines based on the provided temporary record. This function is responsible for populating the page with the relevant purchase matrix line data, specifically for location lines, by copying the data from the temporary record to the page's source record. After setting the data, it checks if there are any records to display and, if so, it applies a selection filter to show only the relevant lines on the page. This ensures that users see only the location lines associated with the purchase order matrix when they navigate to this page.
    /// </summary>
    /// <param name="TempPurchMatrixLine">The temporary record containing the purchase matrix line data.</param>
    procedure SetData(var TempPurchMatrixLine: Record "Purch Matrix Line" temporary)
    begin
        Rec.Copy(TempPurchMatrixLine, true);

        if Rec.Find('-') then; // Check if there are any lines to show, if not, then do not set the selection filter as it is not needed and would hide the "No Records" message on the page.

    end;

    /// <summary>
    /// Gets the selection of purchase matrix lines for the page. This function is responsible for applying a selection filter to the page's source record based on the provided temporary record. By copying the data from the temporary record to the page's source record and then setting the selection filter, it ensures that only the relevant purchase matrix lines are displayed on the page, allowing users to focus on the specific lines they need to work with.
    /// </summary>
    /// <param name="TempPurchMatrixLine">The temporary record containing the purchase matrix line data.</param>
    procedure GetSelection(var TempPurchMatrixLine: Record "Purch Matrix Line" temporary)
    begin
        TempPurchMatrixLine.Copy(Rec, true);
        CurrPage.SetSelectionFilter(TempPurchMatrixLine);
    end;
}