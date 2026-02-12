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
    SourceTableView = sorting("Activity Type", "No.", "Line No.");
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Bin Content" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    Editable = Rec."Manuell created";
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = Rec."Manuell created";
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = Rec."Manuell created";
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = Rec."Manuell created";
                }
                field(Size; Rec.Size)
                {
                    Editable = Rec."Manuell created";
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    Editable = Rec."Manuell created";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by "GTIN Code", switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                    Editable = Rec."Manuell created";
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Whse. Replenishment from Zone"; Rec."Whse. Replenishment from Zone")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Zone Code"; Rec."Zone Code")
                {
                }
                field("Zone Description"; Rec."Zone Description")
                {
                }
                field("Bin Code"; Rec."Bin Code")
                {
                }
                field("Bin Description"; Rec."Bin Description")
                {
                }
                field("Min. Qty."; Rec."Min. Qty.")
                {
                    Editable = false;
                }
                field("Max. Qty."; Rec."Max. Qty.")
                {
                    Editable = false;
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                    Editable = false;
                }
                field("Init. Replenisment Quantity"; Rec."Init. Replenisment Quantity")
                {
                    Editable = false;
                }
                field("Quantity in Transit from Bin"; Rec."Quantity in Transit from Bin")
                {
                    Editable = false;
                }
                field("Quantity in Transit to Bin"; Rec."Quantity in Transit to Bin")
                {
                    Editable = false;
                }
                field("Quantity in Whse. Act. Req. L."; Rec."Quantity in Whse. Act. Req. L.")
                {
                    Editable = false;
                }
                field("Max. Replenisment Quantity"; Rec."Max. Replenisment Quantity")
                {
                    Editable = false;
                }
                field("Available Inventory From Replenishment Zone"; Rec."Available Inv. From Repl. Zone")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = Rec."Manuell created";
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    Style = Favorable;
                    StyleExpr = true;
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                    Editable = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    Editable = false;
                    Visible = false;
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
                field("<Create Time>"; Rec."Manuell created")
                {
                    ToolTip = 'Specifies if the document was manually created.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;
                action("Bin Contents List")
                {
                    Caption = 'Bin Contents List';
                    ToolTip = 'Bin Contents List';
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

