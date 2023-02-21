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
                ShortCutKey = 'Shift+F7';
                ToolTip = 'View or change detailed information about the record on the document or journal line.';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    PurchHeader: Record "Purchase Header";
                    SalesHeader: Record "Sales Header";
                    TransHeader: Record "Transfer Header";
                    ProdOrder: Record "Production Order";
                    ServiceHeader: Record "Service Header";
                    AdviceHeader_LT: Record "BET FN Advice Header";
                begin
                    case Rec."Source Document" of
                        Rec."Source Document"::"Purchase Order":
                            begin
                                PurchHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                Page.Run(Page::"Purchase Order", PurchHeader);
                            end;
                        Rec."Source Document"::"Purchase Return Order":
                            begin
                                PurchHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                Page.Run(Page::"Purchase Return Order", PurchHeader);
                            end;
                        Rec."Source Document"::"Sales Order":
                            begin
                                SalesHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                Page.Run(Page::"Sales Order", SalesHeader);
                            end;
                        Rec."Source Document"::"Sales Return Order":
                            begin
                                SalesHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                Page.Run(Page::"Sales Return Order", SalesHeader);
                            end;
                        Rec."Source Document"::"Inbound Transfer", Rec."Source Document"::"Outbound Transfer":
                            begin
                                TransHeader.Get(Rec."Source No.");
                                Page.Run(Page::"Transfer Order", TransHeader);
                            end;
                        Rec."Source Document"::"Prod. Consumption", Rec."Source Document"::"Prod. Output":
                            begin
                                ProdOrder.Get(Rec."Source Subtype", Rec."Source No.");
                                Page.Run(Page::"Released Production Order", ProdOrder);
                            end;
                        Rec."Source Document"::"Service Order":
                            begin
                                ServiceHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                Page.Run(Page::"Service Order", ServiceHeader);
                            end;
                        Rec."Source Document"::"BET FN Advice":
                            begin
                                AdviceHeader_LT.Get(Rec."Source No.");
                                Page.Run(Page::"BET FN Advice", AdviceHeader_LT);
                                exit;
                            end;
                    end;
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Card_FN_Promoted"; "BET FN Card_FN")
            {
            }
        }
    }
}
