/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
page 5407738 "Regist. Whse. Mov. Req.Subform"
{
    AutoSplitKey = true;
    Caption = 'Request Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Regist. Whse. Activity Request";
    SourceTableView = SORTING("Activity Type", "No.", "Line No.");

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = "Manuell created";
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = "Manuell created";
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = "Manuell created";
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
                    Editable = "Manuell created";
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = "Manuell created";
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Editable = "Manuell created";
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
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
                }
                field("Zone Description"; "Zone Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Zone Description.';
                }
                field("Bin Code"; "Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bin Code.';
                }
                field("Bin Description"; "Bin Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bin Description.';
                }
                field("Min. Qty."; "Min. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the minimum quantity.';
                    Editable = false;
                }
                field("Max. Qty."; "Max. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum quantity.';
                    Editable = false;
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Quantity.';
                    Editable = false;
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
                    Editable = false;
                }
                field("Quantity in Transit to Bin"; "Quantity in Transit to Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity in Transit to Bin".';
                    Editable = false;
                }
                field("Quantity in Whse. Act. Req. L."; "Quantity in Whse. Act. Req. L.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity in Whse. Act. Req. L.".';
                    Editable = false;
                }
                field("Max. Replenisment Quantity"; "Max. Replenisment Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum replenishment quantity.';
                    Editable = false;
                }
                field("Available Inventory From Replenishment Zone"; "Available Inv. From Repl. Zone")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the available inventory on the replenishment zone.';
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Editable = "Manuell created";
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the outstanding quantity.';
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
                field("Canceled Quantity"; "Canceled Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the canceled quantity.';
                    Editable = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity per Unit of Measure.';
                    Editable = false;
                    Visible = false;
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
                field("<Create Time>"; "Manuell created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document was manually created.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action("Bin Contents List")
                {
                    ApplicationArea = All;
                    Caption = 'Bin Contents List';
                    Tooltip = 'Bin Contents List';
                    Image = BinContent;

                    trigger OnAction()
                    begin
                        ShowBinContents();
                    end;
                }
            }
        }
    }

    local procedure ShowBinContents()
    var
        BinContent: Record "Bin Content";
    begin
        BinContent.ShowBinContents("Location Code", "Item No.", "Variant Code", '');
    end;
}

