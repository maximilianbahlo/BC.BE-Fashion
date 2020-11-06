/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407898 "Sales Invoice List Ext" extends "Sales Invoice List"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Shipping Agent Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addafter("Shipping Agent Service Code")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Job Queue Status")
        {
            field("Prices Including VAT"; "Prices Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the prices include VAT.';
            }
            field("Order Quantity"; "Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Quantity.';
            }
        }

        modify(Amount)
        {
            BlankZero = true;
        }

        addafter(Amount)
        {
            field("Amount Including VAT"; "Amount Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount Including VAT.';
                BlankZero = true;
            }
            field("Outstanding Order Quantity"; "Outstanding Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Order Quantity.';
            }
            field("Net Outstanding Order Amount"; "Net Outstanding Order Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
        }
    }

    actions
    {
        addafter("Remove From Job Queue")
        {
            action("Post and print marked Invoices (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Post and print marked Invoices (Selection)';
                Tooltip = 'Post and print marked Invoices (Selection)';
                Image = PostOrder;

                trigger OnAction()
                var
                    SalesHeader_LT: Record "Sales Header";
                    SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                begin
                    Clear(SalesHeader_LT);
                    CurrPage.SetSelectionFilter(SalesHeader_LT);

                    SalesHeaderFunctions_LC.PostMarkedDocuments_FN(SalesHeader_LT, false, true);
                end;
            }
            action(Action5079200)
            {
                ApplicationArea = All;
                Caption = 'Post and print marked Invoices (Selection)';
                Tooltip = 'Post and print marked Invoices (Selection)';
                Image = PostPrint;

                trigger OnAction()
                var
                    SalesHeader_LT: Record "Sales Header";
                    SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                begin
                    Clear(SalesHeader_LT);
                    CurrPage.SetSelectionFilter(SalesHeader_LT);

                    SalesHeaderFunctions_LC.PostMarkedDocuments_FN(SalesHeader_LT, true, true);
                end;
            }
        }
    }
}
