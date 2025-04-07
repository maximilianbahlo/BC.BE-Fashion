/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079233 "BET FN Order Correction Buffer"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Order Correction Buffer';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Order Correction Buffer";
    SourceTableTemporary = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line Type"; Rec."Line Type")
                {
                }
                field("Document Table No."; Rec."Document Table No.")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Customer Name"; Rec."Customer Name")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Colour; Rec.Colour)
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Size; Rec.Size)
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field(Description; Rec.Description)
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Source No. Address"; Rec."Source No. Address")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 2"; Rec."Source No. Address 2")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 3"; Rec."Source No. Address 3")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 4"; Rec."Source No. Address 4")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 5"; Rec."Source No. Address 5")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 6"; Rec."Source No. Address 6")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 7"; Rec."Source No. Address 7")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Source No. Address 8"; Rec."Source No. Address 8")
                {
                    Visible = SourceNoAddressVISIBLE_G;
                }
                field("Substitute Colour Description"; Rec."Substitute Colour Description")
                {
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Affected Quantity"; Rec."Affected Quantity")
                {
                }
                field("Substitute Item No."; Rec."Substitute Item No.")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Variant Code"; Rec."Substitute Variant Code")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Colour"; Rec."Substitute Colour")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Size Run"; Rec."Substitute Size Run")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Size"; Rec."Substitute Size")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Description"; Rec."Substitute Description")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
                field("Substitute Description 2"; Rec."Substitute Description 2")
                {
                    Visible = ItemsInfoFieldsVISIBLE_G;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Show Document")
            {
                Caption = 'Show Document';
                ToolTip = 'Show Document';
                Image = Document;

                trigger OnAction()
                var
                    OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                begin
                    Clear(OrderCorrectionMgt_LC);
                    OrderCorrectionMgt_LC.ShowDocumentofStatisticBuffer(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Show Document_Promoted"; "Show Document")
                {
                }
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
        ItemsInfoFieldsVISIBLE_G: Boolean;
        SourceNoAddressVISIBLE_G: Boolean;

    procedure ShowFields()
    begin
        SourceNoAddressVISIBLE_G := Rec."Line Type" = Rec."Line Type"::"Source No.";
        ItemsInfoFieldsVISIBLE_G := Rec."Line Type" = Rec."Line Type"::"Source No - Item Variant";
    end;
}

