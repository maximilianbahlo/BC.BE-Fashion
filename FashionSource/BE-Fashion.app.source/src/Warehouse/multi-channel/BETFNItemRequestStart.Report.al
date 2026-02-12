/// <summary>
/// [multi-channel]
/// Modules: [item-request]
/// </summary>
report 5079209 "BET FN Item Request Start"
{
    Caption = 'Item Request Start';
    UsageCategory = None;
    DefaultLayout = Word;
    WordLayout = 'layout/ItemRequestStart.docx';
    Extensible = true;
    Permissions = tabledata "Sales Header" = r,
                      tabledata "BET FN Item Request Line" = r;

    dataset
    {
        dataitem(SalesHeader; "Sales Header")
        {
            column(No; "External Document No.") { }

            dataitem(BETFNItemRequestLine; "BET FN Item Request Line")
            {
                DataItemLink = "Source No." = field("No.");
                DataItemTableView = sorting("Source Type", "Source Subtype", "Source No.", "Source Line No.") where("Source Type" = const(37));

                column(ItemNo; "Item No.") { }
                column(Description; Description) { }
                column(Colour; Colour) { }
                column(SizeRun; "Size Run") { }
                column(Size; Size) { }
                column(Quantity; Quantity) { }
                column(ExpectedReceiptDate; "Expected Receipt Date") { }
            }
        }
    }
}