page 5079233 "Order Correction Buffer"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    Caption = 'Order Correction Buffer';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Order Correction Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line Type"; "Line Type")
                {
                }
                field("Document Table No."; "Document Table No.")
                {
                }
                field("Document Type"; "Document Type")
                {
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Customer Name"; "Customer Name")
                {
                }
                field("Item No."; "Item No.")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Colour; Colour)
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Colour Description"; "Colour Description")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Size Run"; "Size Run")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Size; Size)
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Description; Description)
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Description 2"; "Description 2")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Source No. Address"; "Source No. Address")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 2"; "Source No. Address 2")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 3"; "Source No. Address 3")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 4"; "Source No. Address 4")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 5"; "Source No. Address 5")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 6"; "Source No. Address 6")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 7"; "Source No. Address 7")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 8"; "Source No. Address 8")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Substitute Colour Description"; "Substitute Colour Description")
                {
                }
                field("New Shipment Date"; "New Shipment Date")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Affected Quantity"; "Affected Quantity")
                {
                }
                field("Substitute Item No."; "Substitute Item No.")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Variant Code"; "Substitute Variant Code")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Colour"; "Substitute Colour")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Size Run"; "Substitute Size Run")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Size"; "Substitute Size")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Description"; "Substitute Description")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Description 2"; "Substitute Description 2")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Show Document")
            {
                Caption = 'Show Document';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                begin
                    Clear(OrderCorrectionMgt_LC);
                    OrderCorrectionMgt_LC.ShowDocumentofStatisticBuffer(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ShowFields();
    end;

    trigger OnOpenPage()
    begin
        ShowFields();
    end;

    var
        SourceNoAddressVISIBLE_G: Boolean;
        ItemsInfoFieldsVISIBLE_G: Boolean;

    [Scope('OnPrem')]
    procedure ShowFields()
    begin
        SourceNoAddressVISIBLE_G := "Line Type" = "Line Type"::"Source No.";
        ItemsInfoFieldsVISIBLE_G := "Line Type" = "Line Type"::"Source No - Item Variant";
    end;
}

