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
                ShortcutKey = 'Shift+F7';
                ToolTip = 'View or change detailed information about the record on the document or journal line.';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    AdviceHeader_LT: Record "BET FN Advice Header";
                    ProdOrder: Record "Production Order";
                    PurchHeader: Record "Purchase Header";
                    SalesHeader: Record "Sales Header";
                    ServiceHeader: Record "Service Header";
                    TransHeader: Record "Transfer Header";
                    PageManagement: Codeunit "Page Management";
                begin
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension                    
                    case Rec."Source Document" of
                        Rec."Source Document"::"Purchase Order":
                            begin
                                PurchHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                PageManagement.PageRun(PurchHeader);
                            end;
                        Rec."Source Document"::"Purchase Return Order":
                            begin
                                PurchHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                PageManagement.PageRun(PurchHeader);
                            end;
                        Rec."Source Document"::"Sales Order":
                            begin
                                SalesHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                PageManagement.PageRun(SalesHeader);
                            end;
                        Rec."Source Document"::"Sales Return Order":
                            begin
                                SalesHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                PageManagement.PageRun(SalesHeader);
                            end;
                        Rec."Source Document"::"Inbound Transfer", Rec."Source Document"::"Outbound Transfer":
                            begin
                                TransHeader.Get(Rec."Source No.");
                                PageManagement.PageRun(TransHeader);
                            end;
                        Rec."Source Document"::"Prod. Consumption", Rec."Source Document"::"Prod. Output":
                            begin
                                ProdOrder.Get(Rec."Source Subtype", Rec."Source No.");
#pragma warning disable LC0027
                                Page.Run(Page::"Released Production Order", ProdOrder);
#pragma warning restore LC0027
                            end;
                        Rec."Source Document"::"Service Order":
                            begin
                                ServiceHeader.Get(Rec."Source Subtype", Rec."Source No.");
                                PageManagement.PageRun(ServiceHeader);
                            end;
                        Rec."Source Document"::"BET FN Advice":
                            begin
                                AdviceHeader_LT.Get(Rec."Source No.");
                                PageManagement.PageRun(AdviceHeader_LT);
                                exit;
                            end;
                    end;
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension                      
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
