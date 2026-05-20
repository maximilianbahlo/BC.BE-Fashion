query 5079220 "BET FN Purchase Component Sum"
{
    Caption = 'Purchase Component Summary';
    QueryType = Normal;
    Access = Public;
    Permissions =
        tabledata "BET FN Purchase Component Line" = r,
        tabledata Item = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#48640 Pending removal - Use query 5079223 "BET FN Purch Component Sum" (will be removed in 30.0)';
    ObsoleteTag = '28.0';

    elements
    {
        dataitem(BETFNPurchaseComponentLine; "BET FN Purchase Component Line")
        {
            column(ItemNo; "Item No.")
            {
            }
            column(ItemNo2; "Item No. 2")
            {
            }
            column(ModelNo; "Model No.")
            {
            }
            column(ModelVariantCode; "Model Variant Code")
            {
            }
            column(Description; Description)
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(ColourCode; "Colour Code")
            {
            }
            column(SizeRun; "Size Run")
            {
            }
            column(Size; Size)
            {
            }
            column(LotNo; "Lot No.")
            {
            }
            column(PurchaseQuantity; "Purchase Quantity")
            {
                Method = Sum;
            }
            column(Quantity; Quantity)
            {
                Method = Sum;
            }
            column(ComponentQuantity; "Component Quantity")
            {
            }
            column(OutstandingQuantity; "Outstanding Quantity")
            {
                Method = Sum;
            }
            column(QuantityProvided; "Quantity Provided")
            {
                Method = Sum;
            }
            column(CanceledQtyToProvide; "Canceled Qty. to Provide")
            {
                Method = Sum;
            }
            column(ConsumedQuantity; "Consumed Quantity")
            {
                Method = Sum;
            }
            column(QuantityProvidedNotConsumed; "Quantity Provided not Consumed")
            {
                Method = Sum;
            }
            column(PurchaseOutstandingQty; "Purchase Outstanding Qty.")
            {
                Method = Sum;
            }

            filter(DocumentNoFilter; "Document No.")
            { }
            filter(DocumentTypeFilter; "Document Type")
            { }
            filter(InProvidingDocumentFilter; "In Providing Document")
            { }
            filter(QuantityProvidedFilter; "Quantity Provided (Base)")
            { }

            dataitem(Item; Item)
            {
                DataItemLink = "No." = BETFNPurchaseComponentLine."Item No.";

                filter(IngredientFilter; "BET FN Ingredient")
                { }
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
