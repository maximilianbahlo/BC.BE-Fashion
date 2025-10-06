page 5407599 "BET FN ICDS Factbox"
{
    PageType = CardPart;
    ApplicationArea = All;
    Caption = 'IC Drop Shipping';
    Editable = false;
    Extensible = true;
    Permissions = tabledata "Purchase Header" = r,
                      tabledata "Sales Header" = r;

    layout
    {
        area(Content)
        {
            field("Final Cust. Sales Order No."; SalesHeader."No.")
            {
                Caption = 'Final Cust. Sales Order No.';
                ToolTip = 'Specifies the sales order no. of the final customer.';
                trigger OnDrillDown()
                var
                    BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
                begin
                    BETFNICDropShippingMgt.OpenICDropShippingSalesOrder(SalesHeader, SalesHeader2."BET FN ICDS Company Name");
                end;
            }

            field("IC Purchase Order No."; PurchaseHeader."No.")
            {
                Caption = 'IC Purchase Order No.';
                ToolTip = 'Specifies the purchase order no. of the intercompany process.';
                trigger OnDrillDown()
                var
                    BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
                begin
                    BETFNICDropShippingMgt.OpenICDropShippingPurchaseOrder(PurchaseHeader, SalesHeader2."BET FN ICDS Company Name", SourceRecordVariant);
                end;
            }

            field("IC Sales Order No."; SalesHeader2."No.")
            {
                Caption = 'IC Sales Order No.';
                ToolTip = 'Specifies the sales order no. of the intercompany process.';
                trigger OnDrillDown()
                var
                    BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
                begin
                    BETFNICDropShippingMgt.OpenICDropShippingSalesOrder(SalesHeader2, SalesHeader."BET FN ICDS Company Name");
                end;
            }
        }
    }

    var
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SourceRecordVariant: Variant;

    procedure SetSourceRecord(SourceRecordVariant2: Variant)
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        SourceRecordVariant := SourceRecordVariant2;
        BETFNICDropShippingMgt.GetICDropShippingDocuments(SalesHeader, SalesHeader2, PurchaseHeader, SourceRecordVariant);
        CurrPage.Update(false);
    end;
}