/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079293 "BET FN Distribution Order"
{
    // BEDAV DAN #790 13.12.2016 Optimierung Modul

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Distribution Order';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Distribution Hdr Sale";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Allocation Type"; "Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Item Allocation Type"; "Item Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Allocation Type.';
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Importance = Promoted;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Distribute from Location Code"; "Distribute from Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the location code from which will be distributed.';
                    Importance = Promoted;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Contract Quantity"; "Contract Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contract Quantity.';
                }
            }
            part(DistributionLineSub; "BET FN Distribution Order Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Distribution No." = FIELD("No.");
                SubPageView = SORTING("Distribution No.", "Line No.");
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Distribution")
            {
                Caption = '&Distribution';
                action("List all Distributions")
                {
                    ApplicationArea = All;
                    Caption = 'List all Distributions';
                    Tooltip = 'List all Distributions';
                    Image = List;
                    RunObject = Page "BET FN Distribution Shipment D";
                    RunPageLink = "Allocation Type" = CONST(Receivable);
                    RunPageView = SORTING("No.");
                    ShortCutKey = 'Shift+Ctrl+L';
                }
                action(Orders)
                {
                    ApplicationArea = All;
                    Caption = 'Orders';
                    Tooltip = 'Orders';
                    Image = Document;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        DistributionLine_LT: Record "BET FN Distribution Line Sale";
                        Salesheader_LT: Record "Sales Header";
                    begin
                        DistributionLine_LT.Reset();
                        DistributionLine_LT.SetRange("Distribution No.", "No.");
                        DistributionLine_LT.SetRange("Line Type", DistributionLine_LT."Line Type"::Branch);
                        if DistributionLine_LT.Find('-') then
                            repeat
                                if (DistributionLine_LT."Order No." <> '') and
                                   Salesheader_LT.Get("Document Type"::Order, DistributionLine_LT."Order No.")
                                then
                                    Salesheader_LT.Mark(true);
                            until DistributionLine_LT.Next() = 0;
                        Salesheader_LT.MarkedOnly(true);
                        Page.Run(0, Salesheader_LT);
                    end;
                }
            }
            group("&Line")
            {
                Caption = '&Line';
                action("&Order")
                {
                    ApplicationArea = All;
                    Caption = '&Order';
                    Tooltip = '&Order';
                    Image = View;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        DistributionLineBranch_LT: Record "BET FN Distribution Line Sale";
                        Salesheader_LT: Record "Sales Header";
                        SalesOrder_LP: Page "Sales Order";
                        NoOrderExistErr: Label 'No Order exists to this Distribution Line.';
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Init Distribution")
                {
                    ApplicationArea = All;
                    Caption = 'Init Distribution';
                    Tooltip = 'Init Distribution';
                    Image = "Action";
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CancelInputQst: Label 'Cancel input and start again?';
                    begin
                        if not Confirm(CancelInputQst) then
                            exit;
                        CheckIfOrdersCreated(Rec);
                        case "Item Allocation Type" of
                            "Item Allocation Type"::Size:
                                CreateDistributionTypeSize(Rec);
                            "Item Allocation Type"::Lot:
                                CreateDistributionTypeLot(Rec);
                        end;
                        CurrPage.Update();
                    end;
                }
                action("Create Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Create Orders';
                    Tooltip = 'Create Orders';
                    Image = CreateDocuments;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CreateOrdersQst: Label 'Create Orders fom Distribution?';
                    begin
                        if not Confirm(CreateOrdersQst, false) then
                            exit;
                        CreateOrders(Rec);
                    end;
                }
            }
        }
    }
}

