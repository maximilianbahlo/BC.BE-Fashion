/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
page 5407842 "Collective Invoice List Lines"
{
    // beterna MTH 08.10.2018 Objekt erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Source Document Type"; "Source Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Type.';
                }
                field("Source Document No."; "Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Tax Amount"; "Tax Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tax Amount.';
                }
                field("Source Document Date"; "Source Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Date.';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                }
                field("Association No."; "Association No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Association No.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Head Establishment No."; "Head Establishment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Head Establishment No.';
                }
                field(Canceled; Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is canceled.';
                }
            }
        }
    }

    actions
    {
    }
}

