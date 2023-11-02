page 5407600 "BET FN ICDS Return Factbox"
{
    PageType = CardPart;
    ApplicationArea = All;
    Caption = 'IC Drop Shipping';
    Editable = false;

    layout
    {
        area(Content)
        {
            field("Final Cust. Sales Return Order No."; SalesHeader."No.")
            {
                ApplicationArea = All;
                Caption = 'Final Cust. Sales Return Order No.';
                ToolTip = 'Specifies the sales return order no. of the final customer.';
                trigger OnDrillDown()
                var
                    BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
                begin
                    BETFNICDropShippingMgt.OpenICDropShippingSalesReturnOrder(SalesHeader, SalesHeader2."BET FN ICDS Company Name");
                end;
            }

            field("IC Purchase Return Order No."; PurchaseHeader."No.")
            {
                ApplicationArea = All;
                Caption = 'IC Purchase Return Order No.';
                ToolTip = 'Specifies the purchase return order no. of the intercompany process.';
                trigger OnDrillDown()
                var
                    BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
                begin
                    BETFNICDropShippingMgt.OpenICDropShippingPurchaseReturnOrder(PurchaseHeader, SalesHeader2."BET FN ICDS Company Name", SourceRecordVariant);
                end;
            }

            field("IC Sales Return Order No."; SalesHeader2."No.")
            {
                ApplicationArea = All;
                Caption = 'IC Sales Return Order No.';
                ToolTip = 'Specifies the sales return order no. of the intercompany process.';
                trigger OnDrillDown()
                var
                    BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
                begin
                    BETFNICDropShippingMgt.OpenICDropShippingSalesReturnOrder(SalesHeader2, SalesHeader."BET FN ICDS Company Name");
                end;
            }
        }
    }

    var
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        PurchaseHeader: Record "Purchase Header";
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