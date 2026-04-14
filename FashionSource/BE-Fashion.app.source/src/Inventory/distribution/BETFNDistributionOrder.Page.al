/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079293 "BET FN Distribution Order"
{

    Caption = 'Distribution Order';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Distribution Hdr Sale";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Distribution Line Sale" = r,
                      tabledata "Sales Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Document No."; Rec."Document No.")
                {
                }
                field("No."; Rec."No.")
                {
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Item Allocation Type"; Rec."Item Allocation Type")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                    Importance = Promoted;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field("Distribute from Location Code"; Rec."Distribute from Location Code")
                {
                    Importance = Promoted;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("Contract Quantity"; Rec."Contract Quantity")
                {
                }
            }
            part(DistributionLineSub; "BET FN Distribution Order Subp")
            {
                SubPageLink = "Distribution No." = field("No.");
                SubPageView = sorting("Distribution No.", "Line No.");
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Distribution")
            {
                Caption = 'Distribution';
                action("List all Distributions")
                {
                    Caption = 'Overview of all distributions';
                    ToolTip = 'Overview of all distributions';
                    Image = List;
                    RunObject = page "BET FN Distribution Shipment D";
                    RunPageLink = "Allocation Type" = const(Receivable);
                    RunPageView = sorting("No.");
                    ShortcutKey = 'Shift+Ctrl+L';
                }
                action(Orders)
                {
                    Caption = 'Sales Orders';
                    ToolTip = 'Sales Orders';
                    Image = Document;

                    trigger OnAction()
                    var
                        DistributionLine_LT: Record "BET FN Distribution Line Sale";
                        Salesheader_LT: Record "Sales Header";
                        PageManagement: Codeunit "Page Management";
                    begin
                        DistributionLine_LT.Reset();
                        DistributionLine_LT.SetRange("Distribution No.", Rec."No.");
                        DistributionLine_LT.SetRange("Line Type", DistributionLine_LT."Line Type"::Branch);
                        if DistributionLine_LT.Find('-') then
                            repeat
                                if (DistributionLine_LT."Order No." <> '') and
                                   Salesheader_LT.Get(Salesheader_LT."Document Type"::Order, DistributionLine_LT."Order No.")
                                then
                                    Salesheader_LT.Mark(true);
                            until DistributionLine_LT.Next() = 0;
                        Salesheader_LT.MarkedOnly(true);
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(Salesheader_LT), Salesheader_LT);
                    end;
                }
            }
            group("&Line")
            {
                Caption = 'Line';
                action("&Order")
                {
                    Caption = 'Sales Order';
                    ToolTip = 'Sales Order';
                    Image = View;

                    trigger OnAction()
                    var
                        DistributionLineBranch_LT: Record "BET FN Distribution Line Sale";
                        Salesheader_LT: Record "Sales Header";
                        SalesOrder_LP: Page "Sales Order";
                        NoOrderExistErr: Label 'There is no sales order for this distribution line.';
                    begin
                        CurrPage.DistributionLineSub.Page.GetRecord(DistributionLineBranch_LT);
                        if DistributionLineBranch_LT."Order No." <> '' then begin
                            Salesheader_LT.SetRange("Document Type", Salesheader_LT."Document Type"::Order);
                            Salesheader_LT.SetRange("No.", DistributionLineBranch_LT."Order No.");
                            Clear(SalesOrder_LP);
                            SalesOrder_LP.SetTableView(Salesheader_LT);
                            SalesOrder_LP.Run();
                        end else
                            Message(NoOrderExistErr);
                    end;
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Init Distribution")
                {
                    Caption = 'Init Distribution';
                    ToolTip = 'Init Distribution';
                    Image = "Action";

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        CancelInputQst: Label 'Cancel input and start again?';
                    begin
                        if not ConfirmManagement.GetResponse(CancelInputQst, false) then
                            exit;
                        Rec.CheckIfOrdersCreated(Rec);
                        case Rec."Item Allocation Type" of
                            Rec."Item Allocation Type"::Size:
                                Rec.CreateDistributionTypeSize(Rec);
                            Rec."Item Allocation Type"::Lot:
                                Rec.CreateDistributionTypeLot(Rec);
                        end;
                        CurrPage.Update(false);
                    end;
                }
                action("Create Orders")
                {
                    Caption = 'Create Sales Orders';
                    ToolTip = 'Create Sales Orders';
                    Image = CreateDocuments;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateOrdersQst: Label 'Create Sales Orders from Distribution Order?';
                    begin
                        if not ConfirmManagement.GetResponse(CreateOrdersQst, false) then
                            exit;
                        Rec.CreateOrders(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Init Distribution_Promoted"; "Init Distribution")
                {
                }
                actionref("Create Orders_Promoted"; "Create Orders")
                {
                }
                actionref(Orders_Promoted; Orders)
                {
                }
                actionref("&Order_Promoted"; "&Order")
                {
                }
            }
        }
    }
}

