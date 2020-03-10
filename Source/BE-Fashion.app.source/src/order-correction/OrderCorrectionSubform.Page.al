page 5079262 "Order Correction Subform"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Order Correction Line";

    layout
    {
        area(content)
        {
            repeater(Control5079217)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {

                    trigger OnValidate()
                    begin
                        SetFieldsEditable();
                        CurrPage.Update();
                    end;
                }
                field("Item No. 2"; "Item No. 2")
                {

                    trigger OnValidate()
                    begin
                        SetFieldsEditable();
                        CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = ItemEDITABLE_G;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Editable = ItemEDITABLE_G;
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                    Editable = ItemEDITABLE_G;
                }
                field(Size; Size)
                {
                    Editable = ItemEDITABLE_G;
                }
                field("New Shipment Date"; "New Shipment Date")
                {
                    Visible = NewShipmentDateVISIBLE_G;
                }
                field("Substitute Item No."; "Substitute Item No.")
                {
                    Visible = SubstFieldsVISIBLE_G;

                    trigger OnValidate()
                    begin
                        SetFieldsEditable();
                        CurrPage.Update();
                    end;
                }
                field("Substitute Item No. 2"; "Substitute Item No. 2")
                {
                    Visible = SubstFieldsVISIBLE_G;

                    trigger OnValidate()
                    begin
                        SetFieldsEditable();
                        CurrPage.Update();
                    end;
                }
                field("Substitute Variant Code"; "Substitute Variant Code")
                {
                    Editable = SubsEDITABLE_G;
                    Visible = false;
                }
                field("Substitute Colour"; "Substitute Colour")
                {
                    Editable = SubsEDITABLE_G;
                    Visible = SubstFieldsVISIBLE_G;
                }
                field("Substitute Colour Description"; "Substitute Colour Description")
                {
                    Visible = SubstFieldsVISIBLE_G;
                }
                field("Substitute Size Run"; "Substitute Size Run")
                {
                    Editable = SubsEDITABLE_G;
                    Visible = SubstFieldsVISIBLE_G;
                }
                field("Substitute Size"; "Substitute Size")
                {
                    Editable = SubsEDITABLE_G;
                    Visible = SubstFieldsVISIBLE_G;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                Image = "Action";
                action("&Get All Variants")
                {
                    Caption = '&Get All Variants';
                    Image = ItemVariant;

                    trigger OnAction()
                    var
                        OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                    begin
                        OrderCorrectionMgt_LC.GetAllVariantsinCorrectionLine(Rec);
                    end;
                }
                action("Item Text")
                {
                    Caption = 'Item Text';

                    trigger OnAction()
                    var
                        OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                    begin
                        OrderCorrectionMgt_LC.CorrLineTextShowItem(Rec);
                    end;
                }
                action("Substitute Item Text")
                {
                    Caption = 'Substitute Item Text';

                    trigger OnAction()
                    var
                        OrderCorrectionMgt_LC: Codeunit "Order Correction Mgt.";
                    begin
                        OrderCorrectionMgt_LC.CorrLineTextShowSubst(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetFieldsEditable();
    end;

    var
        SubsEDITABLE_G: Boolean;
        ItemEDITABLE_G: Boolean;
        [InDataSet]
        NewShipmentDateVISIBLE_G: Boolean;
        [InDataSet]
        SubstFieldsVISIBLE_G: Boolean;

    [Scope('OnPrem')]
    procedure SetFieldsEditable()
    var
        Item_LT: Record Item;
    begin
        ItemEDITABLE_G := Item_LT.Get("Item No.");
        SubsEDITABLE_G := Item_LT.Get("Substitute Item No.");
    end;

    [Scope('OnPrem')]
    procedure EnableFields(OrderCorrectionHeader_PT: Record "Order Correction Header")
    begin
        NewShipmentDateVISIBLE_G := false;
        SubstFieldsVISIBLE_G := false;

        with OrderCorrectionHeader_PT do
            case Type of
                Type::"New Shipment Date":
                    begin
                        NewShipmentDateVISIBLE_G := true;
                        SubstFieldsVISIBLE_G := false;
                    end;
                Type::Cancel:
                    begin
                        NewShipmentDateVISIBLE_G := false;
                        SubstFieldsVISIBLE_G := false;
                    end;
                Type::Substitute:
                    begin
                        NewShipmentDateVISIBLE_G := false;
                        SubstFieldsVISIBLE_G := true;
                    end;
            end;

        CurrPage.Update(false);
    end;
}

