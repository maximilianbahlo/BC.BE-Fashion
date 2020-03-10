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
                    Editable = "Manuell created";
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = "Manuell created";
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Editable = "Manuell created";
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                    Editable = "Manuell created";
                }
                field(Size; Size)
                {
                    Editable = "Manuell created";
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Editable = "Manuell created";
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Whse. Replenishment from Zone"; "Whse. Replenishment from Zone")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Zone Code"; "Zone Code")
                {
                }
                field("Zone Description"; "Zone Description")
                {
                }
                field("Bin Code"; "Bin Code")
                {
                }
                field("Bin Description"; "Bin Description")
                {
                }
                field("Min. Qty."; "Min. Qty.")
                {
                    Editable = false;
                }
                field("Max. Qty."; "Max. Qty.")
                {
                    Editable = false;
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                    Editable = false;
                }
                field("Init. Replenisment Quantity"; "Init. Replenisment Quantity")
                {
                    Editable = false;
                }
                field("Quantity in Transit from Bin"; "Quantity in Transit from Bin")
                {
                    Editable = false;
                }
                field("Quantity in Transit to Bin"; "Quantity in Transit to Bin")
                {
                    Editable = false;
                }
                field("Quantity in Whse. Act. Req. L."; "Quantity in Whse. Act. Req. L.")
                {
                    Editable = false;
                }
                field("Max. Replenisment Quantity"; "Max. Replenisment Quantity")
                {
                    Editable = false;
                }
                field("Avail. Inventory From Rep.Zone"; "Avail. Inventory From Rep.Zone")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    Editable = "Manuell created";
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    Style = Favorable;
                    StyleExpr = TRUE;
                }
                field("Canceled Quantity"; "Canceled Quantity")
                {
                    Editable = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    Editable = false;
                    Visible = false;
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
                field("<Create Time>"; "Manuell created")
                {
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
                    Caption = 'Bin Contents List';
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

