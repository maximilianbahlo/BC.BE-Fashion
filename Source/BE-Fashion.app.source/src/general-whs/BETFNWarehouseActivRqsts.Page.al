/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
page 5079300 "BET FN Warehouse Activ Rqsts"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Warehouse Activity Requests';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Warehouse Activity Rqst";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Activity Type"; "Activity Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activity Type.';
                    Visible = false;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("Source Subline No."; "Source Subline No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subline No.';
                    Visible = false;
                }
                field("Source Document"; "Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Whse. Replenishment from Zone"; "Whse. Replenishment from Zone")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Zone for Warehouse Replenishment.';
                    Editable = false;
                    Visible = false;
                }
                field("Zone Code"; "Zone Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Zone Code.';
                    Visible = false;
                }
                field("Bin Code"; "Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bin Code.';
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity per Unit of Measure.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Min. Qty."; "Min. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the minimum quantity.';
                }
                field("Max. Qty."; "Max. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum quantity.';
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Quantity.';
                }
                field("Init. Replenisment Quantity"; "Init. Replenisment Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Init. Replenisment Quantity".';
                    Editable = false;
                }
                field("Quantity in Transit from Bin"; "Quantity in Transit from Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity in Transit from Bin".';
                }
                field("Quantity in Transit to Bin"; "Quantity in Transit to Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity in Transit to Bin".';
                }
                field("Quantity in Whse. Act. Req. L."; "Quantity in Whse. Act. Req. L.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity in Whse. Act. Req. L.".';
                }
                field("Max. Replenisment Quantity"; "Max. Replenisment Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum replenishment quantity.';
                }
                field("Available Inventory From Replenishment Zone"; "Available Inv. From Repl. Zone")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the available inventory on the replenishment zone.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the outstanding quantity.';
                }
                field("Qty. Handled"; "Qty. Handled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the handled quantity.';
                }
                field("Canceled Quantity"; "Canceled Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the canceled quantity.';
                    Editable = false;
                }
                field("Create from user"; "Create from user")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                    Editable = false;
                    Visible = false;
                }
                field("Create Date"; "Create Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                    Editable = false;
                    Visible = false;
                }
                field("Create Time"; "Create Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation time.';
                    Editable = false;
                    Visible = false;
                }
                field("Manuell created"; "Manuell created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created manually.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                //     Caption = 'Show &Whse. Document';
                //     Tooltip = 'Show &Whse. Document';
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

