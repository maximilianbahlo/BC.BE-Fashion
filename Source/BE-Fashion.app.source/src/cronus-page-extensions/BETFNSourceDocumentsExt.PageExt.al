/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079217 "BET FN Source Documents Ext" extends "Source Documents"
{
    actions
    {
        addafter(Card)
        {
            action("BET FN Card_FN")
            {
                ApplicationArea = Warehouse;
                Caption = 'Card';
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Shift+F7';
                ToolTip = 'View or change detailed information about the record on the document or journal line.';

                trigger OnAction()
                var
                    PurchHeader: Record "Purchase Header";
                    SalesHeader: Record "Sales Header";
                    TransHeader: Record "Transfer Header";
                    ProdOrder: Record "Production Order";
                    ServiceHeader: Record "Service Header";
                    AdviceHeader_LT: Record "BET FN Advice Header";
                begin
                    case "Source Document" of
                        "Source Document"::"Purchase Order":
                            begin
                                PurchHeader.Get("Source Subtype", "Source No.");
                                Page.Run(Page::"Purchase Order", PurchHeader);
                            end;
                        "Source Document"::"Purchase Return Order":
                            begin
                                PurchHeader.Get("Source Subtype", "Source No.");
                                Page.Run(Page::"Purchase Return Order", PurchHeader);
                            end;
                        "Source Document"::"Sales Order":
                            begin
                                SalesHeader.Get("Source Subtype", "Source No.");
                                Page.Run(Page::"Sales Order", SalesHeader);
                            end;
                        "Source Document"::"Sales Return Order":
                            begin
                                SalesHeader.Get("Source Subtype", "Source No.");
                                Page.Run(Page::"Sales Return Order", SalesHeader);
                            end;
                        "Source Document"::"Inbound Transfer", "Source Document"::"Outbound Transfer":
                            begin
                                TransHeader.Get("Source No.");
                                Page.Run(Page::"Transfer Order", TransHeader);
                            end;
                        "Source Document"::"Prod. Consumption", "Source Document"::"Prod. Output":
                            begin
                                ProdOrder.Get("Source Subtype", "Source No.");
                                Page.Run(Page::"Released Production Order", ProdOrder);
                            end;
                        "Source Document"::"Service Order":
                            begin
                                ServiceHeader.Get("Source Subtype", "Source No.");
                                Page.Run(Page::"Service Order", ServiceHeader);
                            end;
                        "Source Document"::Advice:
                            begin
                                AdviceHeader_LT.Get("Source No.");
                                Page.Run(Page::"BET FN Advice", AdviceHeader_LT);
                                exit;
                            end;
                    end;
                end;
            }
        }
    }
}
