/// <summary>
/// [ident]
/// Modules: 
/// </summary>
page 5079283 "BET FN ID No Reserv Entrs"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Reservation Entries';
    DataCaptionExpression = Rec.TextCaption();
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Reservation Entry";
    Extensible = true;
    Permissions = tabledata "Item Journal Line" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Planning Component" = r,
                      tabledata "Prod. Order Component" = r,
                      tabledata "Prod. Order Line" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Requisition Line" = r,
                      tabledata "Reservation Entry" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Service Line" = r,
                      tabledata "Transfer Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Reservation Status"; Rec."Reservation Status")
                {
                    ToolTip = 'Specifies the Reservation Status.';
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field(Colour; Rec."BET FN Colour")
                {
                    Editable = false;
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec."BET FN Size")
                {
                    Editable = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                    Editable = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No.';
                    Editable = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    ToolTip = 'Specifies the Quantity (Base).';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        ReservEngineMgt_GC.ModifyReservEntry(xRec, Rec."Quantity (Base)", Rec.Description, false);
                        QuantityBaseOnAfterValidate();
                    end;
                }
                field(Printed; Rec."BET FN Printed")
                {
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Visible = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                    Editable = false;
                    Visible = false;
                }
                field("Source ID"; Rec."Source ID")
                {
                    ToolTip = 'Specifies the Source ID.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Batch Name"; Rec."Source Batch Name")
                {
                    ToolTip = 'Specifies the Source Batch Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Ref. No."; Rec."Source Ref. No.")
                {
                    ToolTip = 'Specifies the Source Ref. No.';
                    Editable = false;
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                    Editable = false;
                    Visible = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Editable = false;
                    Visible = false;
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
    }

    var
        ItemJnlLine_GT: Record "Item Journal Line";
        ItemLedgEntry_GT: Record "Item Ledger Entry";
        PlanningComponent_GT: Record "Planning Component";
        ProdOrderComp_GT: Record "Prod. Order Component";
        ProdOrderLine_GT: Record "Prod. Order Line";
        PurchLine_GT: Record "Purchase Line";
        ReqLine_GT: Record "Requisition Line";
        SalesLine_GT: Record "Sales Line";
        ServiceInvLine_GT: Record "Service Line";
        TransLine_GT: Record "Transfer Line";
        PageManagement: Codeunit "Page Management";
        ReservEngineMgt_GC: Codeunit "Reservation Engine Mgt.";

    procedure LookupReservedFor()
    var
        ReservEntry_LT: Record "Reservation Entry";
    begin
        ReservEntry_LT.Get(Rec."Entry No.", false);
        LookupReserved(ReservEntry_LT);
    end;

    procedure LookupReservedFrom()
    var
        ReservEntry_LT: Record "Reservation Entry";
    begin
        ReservEntry_LT.Get(Rec."Entry No.", true);
        LookupReserved(ReservEntry_LT);
    end;

    procedure LookupReserved(ReservEntry_PT: Record "Reservation Entry")
    begin
        case ReservEntry_PT."Source Type" of
            Database::"Sales Line":
                begin
                    SalesLine_GT.Reset();
                    SalesLine_GT.SetRange("Document Type", ReservEntry_PT."Source Subtype");
                    SalesLine_GT.SetRange("Document No.", ReservEntry_PT."Source ID");
                    SalesLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(Page::"Sales Lines", SalesLine_GT);
                end;
            Database::"Requisition Line":
                begin
                    ReqLine_GT.Reset();
                    ReqLine_GT.SetRange("Worksheet Template Name", ReservEntry_PT."Source ID");
                    ReqLine_GT.SetRange("Journal Batch Name", ReservEntry_PT."Source Batch Name");
                    ReqLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(Page::"Requisition Lines", ReqLine_GT);
                end;
            Database::"Purchase Line":
                begin
                    PurchLine_GT.Reset();
                    PurchLine_GT.SetRange("Document Type", ReservEntry_PT."Source Subtype");
                    PurchLine_GT.SetRange("Document No.", ReservEntry_PT."Source ID");
                    PurchLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    Page.RunModal(Page::"Purchase Lines", PurchLine_GT);
                end;
            Database::"Item Journal Line":
                begin
                    ItemJnlLine_GT.Reset();
                    ItemJnlLine_GT.SetRange("Journal Template Name", ReservEntry_PT."Source ID");
                    ItemJnlLine_GT.SetRange("Journal Batch Name", ReservEntry_PT."Source Batch Name");
                    ItemJnlLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    ItemJnlLine_GT.SetRange("Entry Type", ReservEntry_PT."Source Subtype");
                    Page.RunModal(Page::"Item Journal Lines", ItemJnlLine_GT);
                end;
            Database::"Item Ledger Entry":
                begin
                    ItemLedgEntry_GT.Reset();
                    ItemLedgEntry_GT.SetRange("Entry No.", ReservEntry_PT."Source Ref. No.");
                    PageManagement.PageRun(ItemLedgEntry_GT);
                end;
            Database::"Prod. Order Line":
                begin
                    ProdOrderLine_GT.Reset();
                    ProdOrderLine_GT.SetRange(Status, ReservEntry_PT."Source Subtype");
                    ProdOrderLine_GT.SetRange("Prod. Order No.", ReservEntry_PT."Source ID");
                    ProdOrderLine_GT.SetRange("Line No.", ReservEntry_PT."Source Prod. Order Line");
                    PageManagement.PageRun(ProdOrderLine_GT);
                end;
            Database::"Prod. Order Component":
                begin
                    ProdOrderComp_GT.Reset();
                    ProdOrderComp_GT.SetRange(Status, ReservEntry_PT."Source Subtype");
                    ProdOrderComp_GT.SetRange("Prod. Order No.", ReservEntry_PT."Source ID");
                    ProdOrderComp_GT.SetRange("Prod. Order Line No.", ReservEntry_PT."Source Prod. Order Line");
                    ProdOrderComp_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    PageManagement.PageRun(ProdOrderComp_GT);
                end;
            Database::"Planning Component":
                begin
                    PlanningComponent_GT.Reset();
                    PlanningComponent_GT.SetRange("Worksheet Template Name", ReservEntry_PT."Source ID");
                    PlanningComponent_GT.SetRange("Worksheet Batch Name", ReservEntry_PT."Source Batch Name");
                    PlanningComponent_GT.SetRange("Worksheet Line No.", ReservEntry_PT."Source Prod. Order Line");
                    PlanningComponent_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    PageManagement.PageRun(PlanningComponent_GT);
                end;
            Database::"Transfer Line":
                begin
                    TransLine_GT.Reset();
                    TransLine_GT.SetRange("Document No.", ReservEntry_PT."Source ID");
                    TransLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    TransLine_GT.SetRange("Derived From Line No.", ReservEntry_PT."Source Prod. Order Line");
                    PageManagement.PageRun(TransLine_GT);
                end;
            Database::"Service Line":
                begin
                    ServiceInvLine_GT.SetRange("Document Type", ReservEntry_PT."Source Subtype");
                    ServiceInvLine_GT.SetRange("Document No.", ReservEntry_PT."Source ID");
                    ServiceInvLine_GT.SetRange("Line No.", ReservEntry_PT."Source Ref. No.");
                    PageManagement.PageRun(ServiceInvLine_GT);
                end;
        end;
    end;

    local procedure QuantityBaseOnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

