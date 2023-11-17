/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407895 "BET FN Sales Credit Memos Ext" extends "Sales Credit Memos"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Job Queue Status")
        {
            field("BET FN Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the prices include VAT.';
            }
            field("BET FN Order Quantity"; Rec."BET FN Order Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Quantity.';
            }
        }

        modify(Amount)
        {
            BlankZero = true;
        }

        addafter(Amount)
        {
            field("BET FN Cancel"; Rec."Amount Including VAT")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Amount Including VAT.';
                BlankZero = true;
            }
            field("BET FN Outstanding Order Qty"; Rec."BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Outstanding Order Quantity.';
            }
            field("BET FN Net Outstanding Ord Amt"; Rec."BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
            field("BET FN Payment Discount %"; Rec."Payment Discount %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Discount %.';
                Visible = false;
            }
            field("BET FN Shipping Agent Code"; Rec."Shipping Agent Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipping Agent Code.';
            }
            field("BET FN Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Code.';
            }
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Description.';
            }
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Description.';
            }
        }
    }

    actions
    {
        addafter("Remove From Job Queue")
        {
            action("BET FN Posting And Print marked Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Post and print marked Credit Memos';
                ToolTip = 'Post and print marked Credit Memos';
                Image = PostOrder;

                trigger OnAction()
                var
                    SalesHeader_LT: Record "Sales Header";
                    SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                begin
                    Clear(SalesHeader_LT);
                    CurrPage.SetSelectionFilter(SalesHeader_LT);

                    SalesHeaderFunctions_LC.PostMarkedDocuments_FN(SalesHeader_LT, false, true);
                end;
            }
            action("BET FN Post and print marked Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Post and print marked Credit Memos';
                ToolTip = 'Post and print marked Credit Memos';
                Image = PostPrint;

                trigger OnAction()
                var
                    SalesHeader_LT: Record "Sales Header";
                    SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                begin
                    Clear(SalesHeader_LT);
                    CurrPage.SetSelectionFilter(SalesHeader_LT);

                    SalesHeaderFunctions_LC.PostMarkedDocuments_FN(SalesHeader_LT, true, true);
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Posting And Print marked Credit Memos_Promoted"; "BET FN Posting And Print marked Credit Memos")
            {
            }
            actionref("BET FN Post and print marked Credit Memos_Promoted"; "BET FN Post and print marked Credit Memos")
            {
            }
        }
    }
}
