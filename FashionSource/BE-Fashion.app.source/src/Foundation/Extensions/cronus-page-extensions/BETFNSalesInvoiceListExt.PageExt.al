/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407898 "BET FN Sales Invoice List Ext" extends "Sales Invoice List"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipping Agent Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipping Agent Service Code")
        {
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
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
            }
        }

        modify(Amount)
        {
            BlankZero = true;
        }

        addafter(Amount)
        {
            field("BET FN Amount Including VAT"; Rec."Amount Including VAT")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Amount Including VAT.';
                BlankZero = true;
            }
            field("BET FN Outstanding Order Qty"; Rec."BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
            }
            field("BET FN Net Outstanding Ord Amt"; Rec."BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                BlankZero = true;
            }
        }
    }

    actions
    {
        addafter("Remove From Job Queue")
        {
            action("BET FN Posting And Print marked Invoices (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Post and print marked Invoices (Selection)';
                ToolTip = 'Post and print marked Invoices (Selection)';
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
            action("BET FN Post and print marked Invoices (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Post and print marked Invoices (Selection)';
                ToolTip = 'Post and print marked Invoices (Selection)';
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
    }
}
