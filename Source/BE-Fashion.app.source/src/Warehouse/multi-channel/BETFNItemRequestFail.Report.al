/// <summary>
/// [multi-channel]
/// Modules: [item-request]
/// </summary>
report 5079210 "BET FN Item Request Fail"
{
    Caption = 'Item Request Fail';
    UsageCategory = None;
    DefaultLayout = Word;
    WordLayout = 'layout/ItemRequestFail.docx';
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
                column(Quantity; CancelledQty) { }

                trigger OnAfterGetRecord()
                begin
                    if not Canceled and ("Transfer-from Code" <> '') then
                        CurrReport.Skip();

                    if Canceled then
                        CancelledQty := "Canceled Quantity"
                    else
                        CancelledQty := Quantity;
                end;
            }
        }
    }

    var
        CancelledQty: Decimal;
}