/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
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
                }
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
                    Tooltip = 'Specifies if the Document has been created manually.';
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
                    Tooltip = 'Show Bin Contents';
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

