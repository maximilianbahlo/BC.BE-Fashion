page 5407739 "Reg. Whse Mov. Req.PickSubform"
{
    AutoSplitKey = false;
    Caption = 'Request Lines';
    DeleteAllowed = false;
    Editable = false;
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
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("Source Subline No."; "Source Subline No.")
                {
                }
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

