/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079233 "BET FN Order Correction Buffer"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Order Correction Buffer';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Order Correction Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line Type"; "Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                }
                field("Document Table No."; "Document Table No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Table No.';
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Customer Name"; "Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Name.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Source No. Address"; "Source No. Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Address.';
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 2"; "Source No. Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Address 2.';
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 3"; "Source No. Address 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Address 3.';
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 4"; "Source No. Address 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Address 4.';
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 5"; "Source No. Address 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Address 5.';
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 6"; "Source No. Address 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Address 6.';
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 7"; "Source No. Address 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Address 7.';
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 8"; "Source No. Address 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. Address 8.';
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Substitute Colour Description"; "Substitute Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Colour Description.';
                }
                field("New Shipment Date"; "New Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Shipment Date.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Affected Quantity"; "Affected Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Affected Quantity.';
                }
                field("Substitute Item No."; "Substitute Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Item No.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Variant Code"; "Substitute Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Variant Code.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Colour"; "Substitute Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Colour.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Size Run"; "Substitute Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Size Run.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Size"; "Substitute Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Size.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Description"; "Substitute Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Description.';
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Description 2"; "Substitute Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Substitute Description 2.';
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
                ApplicationArea = All;
                Caption = 'Show Document';
                Tooltip = 'Show Document';
                Image = Document;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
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

