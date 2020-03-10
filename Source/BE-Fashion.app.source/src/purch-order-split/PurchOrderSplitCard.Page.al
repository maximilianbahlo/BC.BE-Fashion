page 5407536 "Purch. Order Split Card"
{
    Caption = 'Order Split';
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "Purch. Order Split Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control71011)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        Editable = false;

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Source Document No."; "Source Document No.")
                    {
                        Editable = false;
                    }
                    field("Destination Document No."; "Destination Document No.")
                    {
                        Editable = false;
                    }
                    field("Expected Receipt Date"; "Expected Receipt Date")
                    {
                        Editable = Editable_G;
                    }
                    field("Lead Time Calculation"; "Lead Time Calculation")
                    {
                        Editable = false;
                    }
                    field("Shipment Date Ex Work"; "Shipment Date Ex Work")
                    {
                        Editable = Editable_G;
                    }
                    field("Shipment Method Code"; "Shipment Method Code")
                    {
                        Editable = Editable_G;
                    }
                }
                group(Control71012)
                {
                    ShowCaption = false;
                    field("Shipping Agent Code"; "Shipping Agent Code")
                    {
                        Editable = Editable_G;
                    }
                    field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                    {
                        Editable = Editable_G;
                    }
                    field("Shipping Country/Region Code"; "Shipping Country/Region Code")
                    {
                        Editable = false;
                    }
                    field("Exit Point"; "Exit Point")
                    {
                        Editable = false;
                    }
                    field(Finished; Finished)
                    {
                        Editable = false;
                    }
                }
            }
            part(SplitPurchaseOrderSub; "Purch. Order Split Sub")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Create Split Purchase Order")
            {
                Caption = 'Create Split Purchase Order';
                Image = Split;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'F9';

                trigger OnAction()
                var
                    OrderSplitMgt_LC: Codeunit "Purch. Order Split Mgt.";
                    SplitPurchOrderQst: Label 'Do you really want to split the purchase order %2?';
                    PurchOrderGeneratedMsg: Label 'To purchase order %1 the purchase order %2 was generated.';
                    NoSplitQtyInsertedErr: Label 'There were no split quantities inserted. ';
                begin
                    TestField(Finished, false);
                    if not OrderSplitMgt_LC.CheckSplitQuantities(Rec) then
                        Error(NoSplitQtyInsertedErr);

                    if Confirm(SplitPurchOrderQst, false, "Source Document No.") then
                        if OrderSplitMgt_LC.CreateOrderFromOrderSplitDocument(Rec) then
                            Message(PurchOrderGeneratedMsg, "Source Document No.", "Destination Document No.");
                end;
            }
        //     action(Comments)
        //     {
        //         Caption = 'Comment';
        //         Image = ViewComments;
        //         // RunObject = Page "Comment Sheet";
        //         // RunPageLink = "Table Name" = Const(17),
        //         //               "No." = FIELD("No.");
        //     }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Editable_G := not Finished;
    end;

    var
        Editable_G: Boolean;
}

