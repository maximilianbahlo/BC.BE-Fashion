/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079233 "Warehouse Receipt Ext" extends "Warehouse Receipt"
{
    layout
    {
        addafter("Document Status")
        {
            field("Destination Type"; "Destination Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Type.';
            }
            field("Destination No."; "Destination No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
                ShowMandatory = true;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("Destination Name"; "Destination Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Name.';
            }
            field("Shipping Agent Code"; "Shipping Agent Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Code.';
            }
            field("Currency Code"; "Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Purch Order"; PurchOrder_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Purchase Order No. or the Advice No.';
                Caption = 'Purch. Order No./Advice No.';

                trigger OnLookup(var Text: Text): Boolean
                var
                    WarehouseReceiptFunctions_LC: Codeunit "Warehouse Receipt Functions";
                begin
                    WarehouseReceiptFunctions_LC.LookUpPurchOrder_FN(Rec, PurchOrder_G);
                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                end;

                trigger OnValidate()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "Warehouse Receipt Functions";
                begin
                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                end;
            }
        }

        modify("Vendor Shipment No.")
        {
            ShowMandatory = true;
        }

        addafter("Vendor Shipment No.")
        {
            field("Vendor Invoice No."; "Vendor Invoice No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Invoice No.';
            }
            group(Advice)
            {
                Caption = 'Advice';
                field("Create Advice"; "Create Advice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an advice will be created.';
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    ShowMandatory = true;
                }
                field("Finish Advice"; "Finish Advice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an advice will be finished.';
                }
            }
        }

        addafter(General)
        {
            group("Advice Information")
            {
                Caption = 'Advice Information';
                field("Transport Method"; "Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                    Importance = Promoted;
                }
                field("Transport Method Desc."; "Transport Method Desc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description of the Transport Method.';
                }
                field("Transport Reference"; "Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                    Importance = Promoted;
                }
                field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; "Port of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Port of Arrival"; "Port of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("Bill of Lading No."; "Bill of Lading No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                    Importance = Promoted;
                }
                field("Container Type"; "Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                    Importance = Promoted;
                }
                field("Container No."; "Container No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                    Importance = Promoted;
                }
                field("No. of Boxes"; "No. of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; "Type of shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; "Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field(Weight; Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; "Customs Registration No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customs Registration No.';
                }
            }
            group(Information)
            {
                Caption = 'Information';
            }
        }

        movefirst(Information; "Assigned User ID", "Assignment Date", "Assignment Time", "Sorting Method")

        addfirst(factboxes)
        {
            part(Control5079217; "Item Picture Part")
            {
                ApplicationArea = All;
                Provider = WhseReceiptLines;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control50792018; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = WhseReceiptLines;
                SubPageLink = "No." = FIELD("Item No.");
            }
        }
    }

    actions
    {
        modify(List)
        {
            ShortcutKey = 'Shift+Ctrl+L';
        }

        addafter(List)
        {
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Tooltip = 'Statistics';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    WhseDocStatistics_LP: Page "Whse. Doc. Statistics";
                begin
                    WhseDocStatistics_LP.CallCalculateValues("No.", Database::"Warehouse Receipt Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }
        }

        addafter("Posted &Whse. Receipts")
        {
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintChecklistReport;
                RunObject = Page "Label Print Jobs";
                RunPageLink = "Source Type" = CONST(7316),
                                  "Source No." = FIELD("No.");
                ToolTip = 'Shows all label print jobs that were created from this warehouse receipt.';
            }
        }

        addafter("Get Source Documents")
        {
            action("Assume Purch. Order/Advice")
            {
                ApplicationArea = All;
                Caption = 'Assume Purch. Order/Advice';
                Tooltip = 'Assume Purch. Order/Advice';
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "Warehouse Receipt Functions";
                begin
                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                end;
            }
            action("Get items from order")
            {
                ApplicationArea = All;
                Caption = 'Get items from order';
                Tooltip = 'Get items from order';
                Image = GetLines;
                ShortCutKey = 'Shift+F11';

                trigger OnAction()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "Warehouse Receipt Functions";
                begin
                    WarehouseReceiptFunctions_LC.GetOrderLines_FN(Rec);
                end;
            }
        }

        addafter(CalculateCrossDock)
        {
            action("Create Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the warehouse receipt will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
                begin
                    // beterna THK 17.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromWarehouseReceipt(Rec, false, false, false, true);
                end;
            }
            action("Create Ident Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create Ident Numbers';
                Tooltip = 'Create Ident Numbers';
                Image = CreateSerialNo;

                trigger OnAction()
                var
                    IdentNoMgt_LC: Codeunit "Ident No. Mgmt.";
                    IdentNumbersCreatedMsg: Label 'Ident Numbers created';
                begin
                    IdentNoMgt_LC.CreateIdentNoFromWHReceipt(Rec);
                    Message(IdentNumbersCreatedMsg);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if "No." <> xRec."No." then
            PurchOrder_G := '';
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        PurchOrder_G := '';
    end;

    var
        PurchOrder_G: Code[20];
}
