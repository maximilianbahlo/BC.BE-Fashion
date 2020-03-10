page 5407711 "Warehouse Activity Requests"
{
    Caption = 'Warehouse Activity Requests';
    Editable = false;
    PageType = List;
    SourceTable = "Warehouse Activity Request";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Activity Type"; "Activity Type")
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Source Type"; "Source Type")
                {
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("Source Subline No."; "Source Subline No.")
                {
                    Visible = false;
                }
                field("Source Document"; "Source Document")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Whse. Replenishment from Zone"; "Whse. Replenishment from Zone")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Zone Code"; "Zone Code")
                {
                    Visible = false;
                }
                field("Bin Code"; "Bin Code")
                {
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("EAN-Code"; "EAN-Code")
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                    Visible = false;
                }
                field("Min. Qty."; "Min. Qty.")
                {
                }
                field("Max. Qty."; "Max. Qty.")
                {
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                }
                field("Init. Replenisment Quantity"; "Init. Replenisment Quantity")
                {
                    Editable = false;
                }
                field("Quantity in Transit from Bin"; "Quantity in Transit from Bin")
                {
                }
                field("Quantity in Transit to Bin"; "Quantity in Transit to Bin")
                {
                }
                field("Quantity in Whse. Act. Req. L."; "Quantity in Whse. Act. Req. L.")
                {
                }
                field("Max. Replenisment Quantity"; "Max. Replenisment Quantity")
                {
                }
                field("Avail. Inventory From Rep.Zone"; "Avail. Inventory From Rep.Zone")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                }
                field("Qty. Handled"; "Qty. Handled")
                {
                }
                field("Canceled Quantity"; "Canceled Quantity")
                {
                    Editable = false;
                }
                field("Create from user"; "Create from user")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Create Date"; "Create Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Create Time"; "Create Time")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Manuell created"; "Manuell created")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                // action(Card)
                // {
                //     Caption = 'Card';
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
                //     Caption = 'Show &Whse. Document';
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
        WarehousePutawayRequestsTxt: Label 'Warehouse Put-away Requests';
        WarehousePickRequestsTxt: Label 'Warehouse Pick Requests';
        WarehouseMovementRequestsTxt: Label 'Warehouse Movement Requests';
        WarehouseActivityRequestsTxt: Label 'Warehouse Activity Requests';
        InventoryPutawayRequestsTxt: Label 'Inventory Put-away Requests';
        InventoryPickRequestsTxt: Label 'Inventory Pick Requests';
    begin
        case "Activity Type" of
            "Activity Type"::"Put-away":
                exit(WarehousePutawayRequestsTxt);
            "Activity Type"::Pick:
                exit(WarehousePickRequestsTxt);
            "Activity Type"::Movement:
                exit(WarehouseMovementRequestsTxt);
            "Activity Type"::"Invt. Put-away":
                exit(InventoryPutawayRequestsTxt);
            "Activity Type"::"Invt. Pick":
                exit(InventoryPickRequestsTxt);
            else
                exit(WarehouseActivityRequestsTxt);
        end;
    end;
}

