/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
page 5407841 "BET FN Collective Inv Lt Subp"
{
    // beterna MTH 24.10.2018 Objekt erstellt

    AutoSplitKey = true;
    Caption = 'Lines';
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Collective Inv Lt Ln";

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
                    Editable = false;
                    Visible = false;
                }
                field("Source Document Type"; "Source Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Type.';
                    Editable = false;
                }
                field("Source Document No."; "Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                    Editable = false;
                }
                field("Source Document Date"; "Source Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Date.';
                    Editable = false;
                }
                field("Head Establishment No."; "Head Establishment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Head Establishment No.';
                    Editable = false;
                }
                field("Association No."; "Association No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Association No.';
                    Editable = false;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                    Editable = false;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Editable = false;
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                    Editable = false;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                    Editable = false;
                }
                field("Tax Amount"; "Tax Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tax Amount.';
                    Editable = false;
                }
                field("OUT INVOIC Created"; "OUT INVOIC Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT INVOIC is created.';
                    Editable = false;
                }
                field("EDI Export Entry No."; "EDI Export Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Export Entry No.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(GoToDocument)
            {
                ApplicationArea = All;
                Caption = 'Go To Document';
                Tooltip = 'Go To Document';
                Image = Documents;

                trigger OnAction()
                var
                    SalesInvoiceHeader_LT: Record "Sales Invoice Header";
                    SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
                begin
                    case "Source Document Type" of
                        "Source Document Type"::Invoice:
                            begin
                                SalesInvoiceHeader_LT.SetRange("No.", "Source Document No.");
                                Page.Run(Page::"Posted Sales Invoice", SalesInvoiceHeader_LT);
                            end;
                        "Source Document Type"::"Credit Memo":
                            begin
                                SalesCrMemoHeader_LT.SetRange("No.", "Source Document No.");
                                Page.Run(Page::"Posted Sales Credit Memo", SalesCrMemoHeader_LT);
                            end;
                    end;
                end;
            }
        }
    }
}

