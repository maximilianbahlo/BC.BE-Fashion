page 5407842 "Collective Invoice List Lines"
{
    // beterna MTH 08.10.2018 Objekt erstellt

    Caption = 'Collective Invoice List Lines';
    PageType = List;
    SourceTable = "Collective Invoice List Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Source Document Type"; "Source Document Type")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Tax Amount"; "Tax Amount")
                {
                }
                field("Source Document Date"; "Source Document Date")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                }
                field("Association No."; "Association No.")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Head Establishment No."; "Head Establishment No.")
                {
                }
                field(Canceled; Canceled)
                {
                }
            }
        }
    }

    actions
    {
    }
}

