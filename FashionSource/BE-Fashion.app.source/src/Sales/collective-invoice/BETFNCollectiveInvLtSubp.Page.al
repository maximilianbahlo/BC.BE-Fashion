/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
page 5407841 "BET FN Collective Inv Lt Subp"
{

    AutoSplitKey = true;
    Caption = 'Lines';
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Collective Inv Lt Ln";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Sales Cr.Memo Header" = r,
                      tabledata "Sales Invoice Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    Editable = false;
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    Editable = false;
                }
                field("Source Document Date"; Rec."Source Document Date")
                {
                    Editable = false;
                }
                field("Head Establishment No."; Rec."Head Establishment No.")
                {
                    Editable = false;
                }
                field("Association No."; Rec."Association No.")
                {
                    Editable = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    Editable = false;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("Tax Amount"; Rec."Tax Amount")
                {
                    Editable = false;
                }
                field("OUT INVOIC Created"; Rec."OUT INVOIC Created")
                {
                    Editable = false;
                }
                field("EDI Export Entry No."; Rec."EDI Export Entry No.")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GoToDocument)
            {
                Caption = 'Go To Document';
                ToolTip = 'Go To Document';
                Image = Documents;

                trigger OnAction()
                var
                    SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
                    SalesInvoiceHeader_LT: Record "Sales Invoice Header";
                    PageManagement: Codeunit "Page Management";
                begin
                    case Rec."Source Document Type" of
                        Rec."Source Document Type"::Invoice:
                            begin
                                SalesInvoiceHeader_LT.SetRange("No.", Rec."Source Document No.");
                                PageManagement.PageRun(SalesInvoiceHeader_LT);
                            end;
                        Rec."Source Document Type"::"Credit Memo":
                            begin
                                SalesCrMemoHeader_LT.SetRange("No.", Rec."Source Document No.");
                                PageManagement.PageRun(SalesCrMemoHeader_LT);
                            end;
                    end;
                end;
            }
        }
    }
}

