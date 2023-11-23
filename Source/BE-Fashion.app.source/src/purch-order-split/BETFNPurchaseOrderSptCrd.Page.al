/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
page 5407536 "BET FN Purchase Order Spt Crd"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Purchase Order Split';
    InsertAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Purchase Order Spt Hdr";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control71011)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ToolTip = 'Specifies the No.';
                        Editable = false;

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field("Source Document No."; Rec."Source Document No.")
                    {
                        ToolTip = 'Specifies the Source Document No.';
                        Editable = false;
                    }
                    field("Destination Document No."; Rec."Destination Document No.")
                    {
                        ToolTip = 'Specifies the Destination Document No.';
                        Editable = false;
                    }
                    field("Expected Receipt Date"; Rec."Expected Receipt Date")
                    {
                        ToolTip = 'Specifies the Expected Receipt Date.';
                        Editable = Editable_G;
                    }
                    field("Lead Time Calculation"; Rec."Lead Time Calculation")
                    {
                        ToolTip = 'Specifies the Lead Time Calculation.';
                        Editable = false;
                    }
                    field("Shipment Date Ex Work"; Rec."Shipment Date Ex Work")
                    {
                        ToolTip = 'Specifies the Shipment Date Ex Work.';
                        Editable = Editable_G;
                    }
                    field("Shipment Method Code"; Rec."Shipment Method Code")
                    {
                        ToolTip = 'Specifies the Shipment Method Code.';
                        Editable = Editable_G;
                    }
                }
                group(Control71012)
                {
                    ShowCaption = false;
                    field("Shipping Agent Code"; Rec."Shipping Agent Code")
                    {
                        ToolTip = 'Specifies the Shipping Agent Code.';
                        Editable = Editable_G;
                    }
                    field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                    {
                        ToolTip = 'Specifies the Shipping Agent Service Code.';
                        Editable = Editable_G;
                    }
                    field("Shipping Country/Region Code"; Rec."Shipping Country/Region Code")
                    {
                        ToolTip = 'Specifies the Shipping Country/Region Code.';
                        Editable = false;
                    }
                    field("Exit Point"; Rec."Exit Point")
                    {
                        ToolTip = 'Specifies the Exit Point.';
                        Editable = false;
                    }
                    field(Finished; Rec.Finished)
                    {
                        ToolTip = 'Specifies if a new split purchase order has been created.';
                        Editable = false;
                    }
                }
            }
            part(SplitPurchaseOrderSub; "BET FN Purchase Ord Split Subp")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Create Split Purchase Order")
            {
                Caption = 'Create Split Purchase Order';
                ToolTip = 'Create Split Purchase Order';
                Image = MakeOrder;
                ShortcutKey = 'F9';

                trigger OnAction()
                var
                    OrderSplitMgt_LC: Codeunit "BET FN Purchase Order Spt Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    NoSplitQtyInsertedErr: Label 'No split quantities are given.';
                    PurchOrderGeneratedMsg: Label 'The purchase split order %2 was created for purchase order %1.', Comment = '%1 %2';
                    SplitPurchOrderQst: Label 'Do you want to split the purchase order %1?', Comment = '%1';
                begin
                    Rec.TestField(Finished, false);
                    if not OrderSplitMgt_LC.CheckSplitQuantities(Rec) then
                        Error(NoSplitQtyInsertedErr);

                    if ConfirmManagement.GetResponse(StrSubstNo(SplitPurchOrderQst, Rec."Source Document No."), false) then
                        if OrderSplitMgt_LC.CreateOrderFromOrderSplitDocument(Rec) then
                            Message(PurchOrderGeneratedMsg, Rec."Source Document No.", Rec."Destination Document No.");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create Split Purchase Order_Promoted"; "Create Split Purchase Order")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Editable_G := not Rec.Finished;
    end;

    var
        Editable_G: Boolean;
}

