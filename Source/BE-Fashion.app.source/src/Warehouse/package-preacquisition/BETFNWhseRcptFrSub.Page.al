page 5581080 "BET FN Whse. Rcpt. Fr. Sub"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Whse. Rcpt. Freight L.";
    InsertAllowed = false;
    ModifyAllowed = false;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }

                field("Whse. Rcpt. Package No."; Rec."Whse. Rcpt. Package No.")
                {
                    Editable = false;
                }

                field("Package Preacquisition No."; Rec."Package Preacquisition No.")
                {
                    Editable = false;
                }

                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                }
            }
        }
    }
}
