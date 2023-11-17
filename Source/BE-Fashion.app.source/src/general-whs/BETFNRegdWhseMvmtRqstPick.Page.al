/// <summary>
/// [general-whs]
/// Modules: 
/// </summary>
page 5407739 "BET FN Regd WhseMvmt Rqst Pick"
{
    AutoSplitKey = false;
    Caption = 'Request Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Regd Whse Activ Rqst";
    SourceTableView = sorting("Activity Type", "No.", "Line No.");
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ToolTip = 'Specifies the Source Line No.';
                }
                field("Source Subline No."; Rec."Source Subline No.")
                {
                    ToolTip = 'Specifies the Source Subline No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = Rec."Manuell created";
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Editable = Rec."Manuell created";
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = Rec."Manuell created";
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = Rec."Manuell created";
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = Rec."Manuell created";
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code.';
                    Editable = Rec."Manuell created";
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Whse. Replenishment from Zone"; Rec."Whse. Replenishment from Zone")
                {
                    ToolTip = 'Specifies the Zone for Warehouse Replenishment.';
                    Editable = false;
                    Visible = false;
                }
                field("Zone Code"; Rec."Zone Code")
                {
                    ToolTip = 'Specifies the Zone Code.';
                }
                field("Zone Description"; Rec."Zone Description")
                {
                    ToolTip = 'Specifies the Zone Description.';
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ToolTip = 'Specifies the Bin Code.';
                }
                field("Bin Description"; Rec."Bin Description")
                {
                    ToolTip = 'Specifies the Bin Description.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    Editable = Rec."Manuell created";
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ToolTip = 'Specifies the outstanding quantity.';
                    Style = Favorable;
                    StyleExpr = true;
                }
                field("Canceled Quantity"; Rec."Canceled Quantity")
                {
                    ToolTip = 'Specifies the canceled quantity.';
                    Editable = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the Unit of Measure Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ToolTip = 'Specifies the quantity per Unit of Measure.';
                    Editable = false;
                    Visible = false;
                }
                field("Create from user"; Rec."Create from user")
                {
                    ToolTip = 'Specifies the creating user.';
                    Editable = false;
                    Visible = false;
                }
                field("Create Date"; Rec."Create Date")
                {
                    ToolTip = 'Specifies the creation date.';
                    Editable = false;
                    Visible = false;
                }
                field("Create Time"; Rec."Create Time")
                {
                    ToolTip = 'Specifies the creation time.';
                    Editable = false;
                    Visible = false;
                }
                field("<Create Time>"; Rec."Manuell created")
                {
                    ToolTip = 'Specifies if the Document has been created manually.';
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
                    ToolTip = 'Show Bin Contents';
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

