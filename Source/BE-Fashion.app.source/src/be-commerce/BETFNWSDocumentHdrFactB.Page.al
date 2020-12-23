/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407606 "BET FN WS Document Hdr FactB"
{
    // [be-commerce]

    Caption = 'Webshop Document Detail';
    PageType = CardPart;
    PopulateAllFields = true;

    layout
    {
        area(content)
        {
            field(TotalAmount; TotalAmount_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount.';
                Caption = 'Total Amount';
            }
            field(subtotal; Subtotal_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the subtotal.';
                Caption = 'Sub Total';
            }
            field(ShippingCosts; ShippingCosts_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Costs.';
                Caption = 'Shipping costs';
            }
            field(VoucherTotal; VoucherTotal_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Voucher Total.';
                Caption = 'VoucherTotal';

                trigger OnDrillDown()
                var
                    WebshopDocumentLine_LT: Record "BET FN WS Document Line";
                    WebshopDocumentLineArch_LT: Record "BET FN WS Document Line Arch";
                    WebshopDocumentLinesArch_LP: Page "BET FN WS Documents Lines Arch";
                    WebshopDocumentLines_LP: Page "BET FN WS Document Lines";
                begin
                    if not WebshopArchive_G then begin
                        WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentNo_G);
                        WebshopDocumentLine_LT.SetRange(type, '5');
                        WebshopDocumentLines_LP.SetTableView(WebshopDocumentLine_LT);
                        WebshopDocumentLines_LP.Run();
                    end else begin
                        WebshopDocumentLineArch_LT.SetRange("Document No.", WebshopDocumentNo_G);
                        WebshopDocumentLineArch_LT.SetRange(type, '5');
                        WebshopDocumentLinesArch_LP.SetTableView(WebshopDocumentLineArch_LT);
                        WebshopDocumentLinesArch_LP.Run();
                    end;
                end;
            }
        }
    }

    actions
    {
    }

    var
        WebshopDocumentNo_G: Code[20];
        Subtotal_G: Decimal;
        TotalAmount_G: Decimal;
        ShippingCosts_G: Decimal;
        VoucherTotal_G: Decimal;
        WebshopArchive_G: Boolean;

    [Scope('OnPrem')]
    procedure SetDocHeader(WebshopDocumentHeaderNo_P: Code[20])
    var
        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
        WebshopDocumentLine_LT: Record "BET FN WS Document Line";
        WebshopDocumentHeaderArch_LT: Record "BET FN WS Document Header Arch";
        WebshopDocumentLineArch_LT: Record "BET FN WS Document Line Arch";
        WebshopDocumentImportMgt_LC: Codeunit "BET FN WS Document Import Mgt";
        VoucherSinglePrize_L: Decimal;
    begin
        Clear(VoucherTotal_G);
        Clear(WebshopArchive_G);
        Clear(WebshopDocumentImportMgt_LC);


        WebshopDocumentNo_G := WebshopDocumentHeaderNo_P;
        if WebshopDocumentHeader_LT.Get(WebshopDocumentHeaderNo_P) then begin
            if not WebshopDocumentImportMgt_LC.EvaluateValue(TotalAmount_G, WebshopDocumentHeader_LT.totalAmount, WebshopDocumentHeader_LT."Currency Code") then
                TotalAmount_G := 0;

            if not WebshopDocumentImportMgt_LC.EvaluateValue(Subtotal_G, WebshopDocumentHeader_LT.subtotal, WebshopDocumentHeader_LT."Currency Code") then
                Subtotal_G := 0;

            if not WebshopDocumentImportMgt_LC.EvaluateValue(ShippingCosts_G, WebshopDocumentHeader_LT.shippingCosts, WebshopDocumentHeader_LT."Currency Code") then
                ShippingCosts_G := 0;

            WebshopDocumentLine_LT.Reset();
            WebshopDocumentLine_LT.SetRange("Document No.", WebshopDocumentHeaderNo_P);
            WebshopDocumentLine_LT.SetRange(type, '5');
            if not WebshopDocumentLine_LT.IsEmpty() then
                repeat
                    if not WebshopDocumentImportMgt_LC.EvaluateValue(VoucherSinglePrize_L, WebshopDocumentLine_LT.singlePrice, WebshopDocumentHeader_LT."Currency Code") then
                        VoucherSinglePrize_L := 0;

                    VoucherTotal_G := VoucherTotal_G + VoucherSinglePrize_L;
                until WebshopDocumentLine_LT.Next() = 0;
        end else
            if WebshopDocumentHeaderArch_LT.Get(WebshopDocumentHeaderNo_P) then begin
                // Archiv
                WebshopArchive_G := true;

                Subtotal_G := WebshopDocumentHeaderArch_LT."Sub Total";
                ShippingCosts_G := WebshopDocumentHeaderArch_LT."Shipping Cost";
                TotalAmount_G := WebshopDocumentHeaderArch_LT."Total Amount";

                WebshopDocumentLineArch_LT.Reset();
                WebshopDocumentLineArch_LT.SetRange("Document No.", WebshopDocumentHeaderNo_P);
                WebshopDocumentLineArch_LT.SetRange(type, '5');
                if not WebshopDocumentLineArch_LT.IsEmpty() then
                    repeat
                        if not WebshopDocumentImportMgt_LC.EvaluateValue(VoucherSinglePrize_L, WebshopDocumentLineArch_LT.singlePrice, WebshopDocumentHeaderArch_LT."Currency Code") then
                            VoucherSinglePrize_L := 0;

                        VoucherTotal_G := VoucherTotal_G + VoucherSinglePrize_L;
                    until WebshopDocumentLineArch_LT.Next() = 0;
            end;

        CurrPage.Update(false);
    end;
}

