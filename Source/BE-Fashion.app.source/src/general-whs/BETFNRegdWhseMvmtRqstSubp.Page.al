/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
page 5407738 "BET FN Regd WhseMvmt Rqst Subp"
{
    AutoSplitKey = true;
    Caption = 'Request Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Regd Whse Activ Rqst";
    SourceTableView = SORTING("Activity Type", "No.", "Line No.");

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = Rec."Manuell created";
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = Rec."Manuell created";
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = Rec."Manuell created";
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = Rec."Manuell created";
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = Rec."Manuell created";
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Editable = Rec."Manuell created";
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Whse. Replenishment from Zone"; Rec."Whse. Replenishment from Zone")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Zone for Warehouse Replenishment.';
                    Editable = false;
                    Visible = false;
                }
                field("Zone Code"; Rec."Zone Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Zone Code.';
                }
                field("Zone Description"; Rec."Zone Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Zone Description.';
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bin Code.';
                }
                field("Bin Description"; Rec."Bin Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bin Description.';
                }
                field("Min. Qty."; Rec."Min. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the minimum quantity.';
                    Editable = false;
                }
                field("Max. Qty."; Rec."Max. Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum quantity.';
                    Editable = false;
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Quantity.';
                    Editable = false;
                }
                field("Init. Replenisment Quantity"; Rec."Init. Replenisment Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Init. Replenisment Quantity".';
                    Editable = false;
                }
                field("Quantity in Transit from Bin"; Rec."Quantity in Transit from Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity in Transit from Bin".';
                    Editable = false;
                }
                field("Quantity in Transit to Bin"; Rec."Quantity in Transit to Bin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity in Transit to Bin".';
                    Editable = false;
                }
                field("Quantity in Whse. Act. Req. L."; Rec."Quantity in Whse. Act. Req. L.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Quantity in Whse. Act. Req. L.".';
                    Editable = false;
                }
                field("Max. Replenisment Quantity"; Rec."Max. Replenisment Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum replenishment quantity.';
                    Editable = false;
                }
                field("Available Inventory From Replenishment Zone"; Rec."Available Inv. From Repl. Zone")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the available inventory on the replenishment zone.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Editable = Rec."Manuell created";
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the outstanding quantity.';
                    Style = Favorable;
                    StyleExpr = true;
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the canceled quantity.';
                    Editable = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity per Unit of Measure.';
                    Editable = false;
                    Visible = false;
                }
                field("Create from user"; Rec."Create from user")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                    Editable = false;
                    Visible = false;
                }
                field("Create Date"; Rec."Create Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                    Editable = false;
                    Visible = false;
                }
                field("Create Time"; Rec."Create Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation time.';
                    Editable = false;
                    Visible = false;
                }
                field("<Create Time>"; Rec."Manuell created")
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
        BinContent.ShowBinContents(Rec."Location Code", Rec."Item No.", Rec."Variant Code", '');
    end;
}

