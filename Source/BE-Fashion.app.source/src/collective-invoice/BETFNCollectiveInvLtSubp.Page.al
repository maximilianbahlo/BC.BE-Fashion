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
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Type.';
                    Editable = false;
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                    Editable = false;
                }
                field("Source Document Date"; Rec."Source Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Date.';
                    Editable = false;
                }
                field("Head Establishment No."; Rec."Head Establishment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Head Establishment No.';
                    Editable = false;
                }
                field("Association No."; Rec."Association No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Association No.';
                    Editable = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                    Editable = false;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                    Editable = false;
                }
                field("Tax Amount"; Rec."Tax Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tax Amount.';
                    Editable = false;
                }
                field("OUT INVOIC Created"; Rec."OUT INVOIC Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT INVOIC is created.';
                    Editable = false;
                }
                field("EDI Export Entry No."; Rec."EDI Export Entry No.")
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
                    case Rec."Source Document Type" of
                        Rec."Source Document Type"::Invoice:
                            begin
                                SalesInvoiceHeader_LT.SetRange("No.", Rec."Source Document No.");
                                Page.Run(Page::"Posted Sales Invoice", SalesInvoiceHeader_LT);
                            end;
                        Rec."Source Document Type"::"Credit Memo":
                            begin
                                SalesCrMemoHeader_LT.SetRange("No.", Rec."Source Document No.");
                                Page.Run(Page::"Posted Sales Credit Memo", SalesCrMemoHeader_LT);
                            end;
                    end;
                end;
            }
        }
    }
}

