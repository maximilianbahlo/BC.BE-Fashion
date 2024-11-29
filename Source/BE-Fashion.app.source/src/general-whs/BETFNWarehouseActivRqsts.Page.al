/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
page 5079300 "BET FN Warehouse Activ Rqsts"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Warehouse Activity Requests';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Warehouse Activity Rqst";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Activity Type"; Rec."Activity Type")
                {
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                }
                field("Source Subline No."; Rec."Source Subline No.")
                {
                    Visible = false;
                }
                field("Source Document"; Rec."Source Document")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Whse. Replenishment from Zone"; Rec."Whse. Replenishment from Zone")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Zone Code"; Rec."Zone Code")
                {
                    Visible = false;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field("Min. Qty."; Rec."Min. Qty.")
                {
                }
                field("Max. Qty."; Rec."Max. Qty.")
                {
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                }
                field("Init. Replenisment Quantity"; Rec."Init. Replenisment Quantity")
                {
                    Editable = false;
                }
                field("Quantity in Transit from Bin"; Rec."Quantity in Transit from Bin")
                {
                }
                field("Quantity in Transit to Bin"; Rec."Quantity in Transit to Bin")
                {
                }
                field("Quantity in Whse. Act. Req. L."; Rec."Quantity in Whse. Act. Req. L.")
                {
                }
                field("Max. Replenisment Quantity"; Rec."Max. Replenisment Quantity")
                {
                }
                field("Available Inventory From Replenishment Zone"; Rec."Available Inv. From Repl. Zone")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                }
                field("Qty. Handled"; Rec."Qty. Handled")
                {
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                    Editable = false;
                }
                field("Create from user"; Rec."Create from user")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Create Date"; Rec."Create Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Create Time"; Rec."Create Time")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Manuell created"; Rec."Manuell created")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;
                // action(Card)
                // {
                //    ApplicationArea = All;
                //     Caption = 'Card';
                // Tooltip = 'Card';
                //     Image = EditLines;
                //     Promoted = true;
                //     PromotedCategory = Process;
                //     PromotedIsBig = true;
                //     ShortCutKey = 'Shift+F7';

                //     trigger OnAction()
                //     begin
                //         //ShowActivityDoc;
                //     end;
                // }
                // action("Show &Whse. Document")
                // {
                // ApplicationArea = All;
                //     Caption = 'Show Whse. Document';
                //     ToolTip = 'Show Whse. Document';
                //     Image = ViewOrder;
                //     Promoted = true;
                //     PromotedCategory = Process;

                //     trigger OnAction()
                //     begin
                //         //ShowWhseDoc;
                //     end;
                // }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.Caption(FormCaption());
    end;

    local procedure FormCaption(): Text[250]
    var
        InventoryPickRequestsTxt: Label 'Inventory Pick Requests';
        InventoryPutawayRequestsTxt: Label 'Inventory Put-away Requests';
        WarehouseActivityRequestsTxt: Label 'Warehouse Activity Requests';
        WarehouseMovementRequestsTxt: Label 'Warehouse Movement Requests';
        WarehousePickRequestsTxt: Label 'Warehouse Pick Requests';
        WarehousePutawayRequestsTxt: Label 'Warehouse Put-away Requests';
    begin
        case Rec."Activity Type" of
            Rec."Activity Type"::"Put-away":
                exit(WarehousePutawayRequestsTxt);
            Rec."Activity Type"::Pick:
                exit(WarehousePickRequestsTxt);
            Rec."Activity Type"::Movement:
                exit(WarehouseMovementRequestsTxt);
            Rec."Activity Type"::"Invt. Put-away":
                exit(InventoryPutawayRequestsTxt);
            Rec."Activity Type"::"Invt. Pick":
                exit(InventoryPickRequestsTxt);
            else
                exit(WarehouseActivityRequestsTxt);
        end;
    end;
}

