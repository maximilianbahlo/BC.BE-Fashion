page 5581080 "BET FN Whse. Rcpt. Fr. Sub"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Whse. Rcpt. Freight L.";
    InsertAllowed = false;
    ModifyAllowed = false;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the line no. of the line.';
                    Visible = false;
                }

                field("Whse. Rcpt. Package No."; Rec."Whse. Rcpt. Package No.")
                {
                    ToolTip = 'Specifies the number of the entered receipt package.';
                    Editable = false;
                }

                field("Package Preacquisition No."; Rec."Package Preacquisition No.")
                {
                    ToolTip = 'Specifies the number of the package preacquisition document from which the package was created.';
                    Editable = false;
                }

                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the total quantity of items that are in the whse. receipt package.';
                    Editable = false;
                }
            }
        }
    }
}
