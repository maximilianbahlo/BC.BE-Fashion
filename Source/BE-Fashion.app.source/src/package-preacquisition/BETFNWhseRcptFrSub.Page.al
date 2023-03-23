page 5581080 "BET FN Whse. Rcpt. Fr. Sub"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Whse. Rcpt. Freight L.";
    InsertAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line no. of the line.';
                    Visible = false;
                }

                field("Whse. Rcpt. Package No."; Rec."Whse. Rcpt. Package No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the entered receipt package.';
                    Editable = false;
                }

                field("Package Preacquisition No."; Rec."Package Preacquisition No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the package preacquisition document from which the package was created.';
                    Editable = false;
                }

                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity of items that are in the whse. receipt package.';
                    Editable = false;
                }
            }
        }
    }
}
