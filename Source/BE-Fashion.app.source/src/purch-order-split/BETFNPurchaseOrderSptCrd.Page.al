/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
page 5407536 "BET FN Purchase Order Spt Crd"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Order Split';
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Purchase Order Spt Hdr";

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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Editable = false;

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Source Document No."; "Source Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Source Document No.';
                        Editable = false;
                    }
                    field("Destination Document No."; "Destination Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Destination Document No.';
                        Editable = false;
                    }
                    field("Expected Receipt Date"; "Expected Receipt Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Expected Receipt Date.';
                        Editable = Editable_G;
                    }
                    field("Lead Time Calculation"; "Lead Time Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lead Time Calculation.';
                        Editable = false;
                    }
                    field("Shipment Date Ex Work"; "Shipment Date Ex Work")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment Date Ex Work.';
                        Editable = Editable_G;
                    }
                    field("Shipment Method Code"; "Shipment Method Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment Method Code.';
                        Editable = Editable_G;
                    }
                }
                group(Control71012)
                {
                    ShowCaption = false;
                    field("Shipping Agent Code"; "Shipping Agent Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipping Agent Code.';
                        Editable = Editable_G;
                    }
                    field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipping Agent Service Code.';
                        Editable = Editable_G;
                    }
                    field("Shipping Country/Region Code"; "Shipping Country/Region Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipping Country/Region Code.';
                        Editable = false;
                    }
                    field("Exit Point"; "Exit Point")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Exit Point.';
                        Editable = false;
                    }
                    field(Finished; Finished)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the process is finished.';
                        Editable = false;
                    }
                }
            }
            part(SplitPurchaseOrderSub; "BET FN Purchase Ord Split Subp")
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Create Split Purchase Order';
                Tooltip = 'Create Split Purchase Order';
                Image = Split;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'F9';

                trigger OnAction()
                var
                    OrderSplitMgt_LC: Codeunit "BET FN Purchase Order Spt Mgt";
                    SplitPurchOrderQst: Label 'Do you really want to split the purchase order %2?', Comment = '%2';
                    PurchOrderGeneratedMsg: Label 'To purchase order %1 the purchase order %2 was generated.', Comment = '%1 %2';
                    NoSplitQtyInsertedErr: Label 'There were no split quantities inserted.';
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
            //    ApplicationArea = All;
            //         Caption = 'Comment';
            //         Tooltip = 'Comment';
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

