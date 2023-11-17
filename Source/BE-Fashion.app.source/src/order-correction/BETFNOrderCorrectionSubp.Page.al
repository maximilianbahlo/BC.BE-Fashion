/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5079262 "BET FN Order Correction Subp"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen

    AutoSplitKey = true;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Order Correction Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control5079217)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';

                    trigger OnValidate()
                    begin
                        SetFieldsEditable();
                        CurrPage.Update();
                    end;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';

                    trigger OnValidate()
                    begin
                        SetFieldsEditable();
                        CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Editable = ItemEDITABLE_G;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = ItemEDITABLE_G;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = ItemEDITABLE_G;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = ItemEDITABLE_G;
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                    ToolTip = 'Specifies the New Shipment Date.';
                    Visible = NewShipmentDateVISIBLE_G;
                }
                field("Substitute Item No."; Rec."Substitute Item No.")
                {
                    ToolTip = 'Specifies the Substitute Item No.';
                    Visible = SubstFieldsVISIBLE_G;

                    trigger OnValidate()
                    begin
                        SetFieldsEditable();
                        CurrPage.Update();
                    end;
                }
                field("Substitute Item No. 2"; Rec."Substitute Item No. 2")
                {
                    ToolTip = 'Specifies the Substitute Item No. 2.';
                    Visible = SubstFieldsVISIBLE_G;

                    trigger OnValidate()
                    begin
                        SetFieldsEditable();
                        CurrPage.Update();
                    end;
                }
                field("Substitute Variant Code"; Rec."Substitute Variant Code")
                {
                    ToolTip = 'Specifies the Substitute Variant Code.';
                    Editable = SubsEDITABLE_G;
                    Visible = false;
                }
                field("Substitute Colour"; Rec."Substitute Colour")
                {
                    ToolTip = 'Specifies the Substitute Colour.';
                    Editable = SubsEDITABLE_G;
                    Visible = SubstFieldsVISIBLE_G;
                }
                field("Substitute Colour Description"; Rec."Substitute Colour Description")
                {
                    ToolTip = 'Specifies the Substitute Colour Description.';
                    Visible = SubstFieldsVISIBLE_G;
                }
                field("Substitute Size Run"; Rec."Substitute Size Run")
                {
                    ToolTip = 'Specifies the Substitute Size Run.';
                    Editable = SubsEDITABLE_G;
                    Visible = SubstFieldsVISIBLE_G;
                }
                field("Substitute Size"; Rec."Substitute Size")
                {
                    ToolTip = 'Specifies the Substitute Size.';
                    Editable = SubsEDITABLE_G;
                    Visible = SubstFieldsVISIBLE_G;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                Image = "Action";
                action("&Get All Variants")
                {
                    Caption = 'Get All Variants';
                    ToolTip = 'Get All Variants';
                    Image = ItemVariant;

                    trigger OnAction()
                    var
                        OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                    begin
                        OrderCorrectionMgt_LC.GetAllVariantsinCorrectionLine(Rec);
                    end;
                }
                action("Item Text")
                {
                    Caption = 'Item Text';
                    ToolTip = 'Item Text';
                    Image = Text;

                    trigger OnAction()
                    var
                        OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
                    begin
                        OrderCorrectionMgt_LC.CorrLineTextShowItem(Rec);
                    end;
                }
                action("Substitute Item Text")
                {
                    Caption = 'Substitute Item Text';
                    ToolTip = 'Substitute Item Text';
                    Image = Text;

                    trigger OnAction()
                    var
                        OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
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
        ItemEDITABLE_G: Boolean;
        NewShipmentDateVISIBLE_G: Boolean;
        SubsEDITABLE_G: Boolean;
        SubstFieldsVISIBLE_G: Boolean;

    procedure SetFieldsEditable()
    var
        Item_LT: Record Item;
    begin
        ItemEDITABLE_G := Item_LT.Get(Rec."Item No.");
        SubsEDITABLE_G := Item_LT.Get(Rec."Substitute Item No.");
    end;

    procedure EnableFields(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header")
    begin
        NewShipmentDateVISIBLE_G := false;
        SubstFieldsVISIBLE_G := false;

        case OrderCorrectionHeader_PT.Type of
            OrderCorrectionHeader_PT.Type::"New Shipment Date":
                begin
                    NewShipmentDateVISIBLE_G := true;
                    SubstFieldsVISIBLE_G := false;
                end;
            OrderCorrectionHeader_PT.Type::Cancel:
                begin
                    NewShipmentDateVISIBLE_G := false;
                    SubstFieldsVISIBLE_G := false;
                end;
            OrderCorrectionHeader_PT.Type::Substitute:
                begin
                    NewShipmentDateVISIBLE_G := false;
                    SubstFieldsVISIBLE_G := true;
                end;
        end;

        CurrPage.Update(false);
    end;
}

