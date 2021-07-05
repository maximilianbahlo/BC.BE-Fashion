/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
// pageextension 402 "BET FN Sls Ord Statistics Ext" extends "Sales Order Statistics"
// {
//     layout
//     {
//         addafter("TotalAdjCostLCY[1] - TotalSalesLineLCY[1].""Unit Cost (LCY)""")
//         {
//             field("TotalSalesLine[1].Quantity+SumQtyCanceled_G"; TotalSalesLine[1].Quantity + SumQtyCanceled_G)
//             {
//                 ApplicationArea = All;
// Tooltip = 'Specifies the TotalSalesLine[1].Quantity+SumQtyCanceled_G.';
//                 BlankZero = true;
//                 Caption = 'Total Quantity (Incl. Cancel)';
//                 DecimalPlaces = 0 : 2;
//                 Editable = false;
//             }
//             field("TotalAmount1[1]+SumAmountCanceled_G"; TotalAmount1[1] + SumAmountCanceled_G)
//             {
//                 ApplicationArea = All;
//  Tooltip = 'Specifies the TotalAmount1[1]+SumAmountCanceled_G.';
//                 Caption = 'Total Amount (Incl. Cancel)';
//                 Editable = false;
//             }
//         }
//     }

// local procedure RefreshOnAfterGetRecord()
// var
//     SalesLine: Record "Sales Line";
//     TempSalesLine: Record "Sales Line" temporary;
//     SalesPostPrepayments: Codeunit "Sales-Post Prepayments";
//     OptionValueOutOfRange: Integer;
//     SalesLineFunctions_LC: Codeunit "Sales Line Functions";
// begin
//     CurrPage.Caption(StrSubstNo(Text000, "Document Type"));

//     if PrevNo = "No." then
//         exit;
//     PrevNo := "No.";
//     FilterGroup(2);
//     SetRange("No.", PrevNo);
//     FilterGroup(0);

//     Clear(SalesLine);
//     Clear(TotalSalesLine);
//     Clear(TotalSalesLineLCY);

//     for i := 1 to 3 do begin
//         TempSalesLine.DeleteAll();
//         Clear(TempSalesLine);
//         Clear(SalesPost);
//         SalesPost.GetSalesLines(Rec, TempSalesLine, i - 1);
//         Clear(SalesPost);
//         case i of
//             1:
//                 SalesLine.CalcVATAmountLines(0, Rec, TempSalesLine, TempVATAmountLine1);
//             2:
//                 SalesLine.CalcVATAmountLines(0, Rec, TempSalesLine, TempVATAmountLine2);
//             3:
//                 SalesLine.CalcVATAmountLines(0, Rec, TempSalesLine, TempVATAmountLine3);
//         end;

//         SalesPost.SumSalesLinesTemp(
//           Rec, TempSalesLine, i - 1, TotalSalesLine[i], TotalSalesLineLCY[i],
//           VATAmount[i], VATAmountText[i], ProfitLCY[i], ProfitPct[i], TotalAdjCostLCY[i]);

//         if i = 3 then
//             TotalAdjCostLCY[i] := TotalSalesLineLCY[i]."Unit Cost (LCY)";

//         AdjProfitLCY[i] := TotalSalesLineLCY[i].Amount - TotalAdjCostLCY[i];
//         if TotalSalesLineLCY[i].Amount <> 0 then
//             AdjProfitPct[i] := Round(AdjProfitLCY[i] / TotalSalesLineLCY[i].Amount * 100, 0.1);

//         if "Prices Including VAT" then begin
//             TotalAmount2[i] := TotalSalesLine[i].Amount;
//             TotalAmount1[i] := TotalAmount2[i] + VATAmount[i];
//             TotalSalesLine[i]."Line Amount" := TotalAmount1[i] + TotalSalesLine[i]."Inv. Discount Amount";
//         end else begin
//             TotalAmount1[i] := TotalSalesLine[i].Amount;
//             TotalAmount2[i] := TotalSalesLine[i]."Amount Including VAT";
//         end;
//     end;
//     TempSalesLine.DeleteAll();
//     Clear(TempSalesLine);
//     SalesPostPrepayments.GetSalesLines(Rec, 0, TempSalesLine);
//     SalesPostPrepayments.SumPrepmt(
//       Rec, TempSalesLine, TempVATAmountLine4, PrepmtTotalAmount, PrepmtVATAmount, PrepmtVATAmountText);
//     PrepmtInvPct :=
//       Pct(TotalSalesLine[1]."Prepmt. Amt. Inv.", PrepmtTotalAmount);
//     PrepmtDeductedPct :=
//       Pct(TotalSalesLine[1]."Prepmt Amt Deducted", TotalSalesLine[1]."Prepmt. Amt. Inv.");
//     if "Prices Including VAT" then begin
//         PrepmtTotalAmount2 := PrepmtTotalAmount;
//         PrepmtTotalAmount := PrepmtTotalAmount + PrepmtVATAmount;
//     end else
//         PrepmtTotalAmount2 := PrepmtTotalAmount + PrepmtVATAmount;

//     if Cust.Get("Bill-to Customer No.") then
//         Cust.CalcFields("Balance (LCY)")
//     else
//         Clear(Cust);

//     case true of
//         Cust."Credit Limit (LCY)" = 0:
//             CreditLimitLCYExpendedPct := 0;
//         Cust."Balance (LCY)" / Cust."Credit Limit (LCY)" < 0:
//             CreditLimitLCYExpendedPct := 0;
//         Cust."Balance (LCY)" / Cust."Credit Limit (LCY)" > 1:
//             CreditLimitLCYExpendedPct := 10000;
//         else
//             CreditLimitLCYExpendedPct := Round(Cust."Balance (LCY)" / Cust."Credit Limit (LCY)" * 10000, 1);
//     end;

//     TempVATAmountLine1.ModifyAll(Modified, false);
//     TempVATAmountLine2.ModifyAll(Modified, false);
//     TempVATAmountLine3.ModifyAll(Modified, false);
//     TempVATAmountLine4.ModifyAll(Modified, false);

//     OptionValueOutOfRange := -1;
//     PrevTab := OptionValueOutOfRange;
//     Clear(SumQtyCanceled_G);
//     Clear(SumAmountCanceled_G);
//     SalesLineFunctions_LC.CalcSumQtiesCanceled_FN(Rec, SumQtyCanceled_G, SumAmountCanceled_G);

//     UpdateHeaderInfo(2, TempVATAmountLine2);
// end;

//     var
//         SumQtyCanceled_G: Decimal;
//         SumAmountCanceled_G: Decimal;
// }
