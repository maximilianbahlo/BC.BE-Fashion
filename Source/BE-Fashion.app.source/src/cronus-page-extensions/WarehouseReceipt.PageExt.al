pageextension 5079233 "Warehouse Receipt Ext" extends "Warehouse Receipt"
{
    layout
    {
        addafter("Document Status")
        {
            field("Destination Type"; "Destination Type")
            {
            }
            field("Destination No."; "Destination No.")
            {
                ShowMandatory = true;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("Destination Name"; "Destination Name")
            {
            }
            field("Shipping Agent Code"; "Shipping Agent Code")
            {
            }
            field("Currency Code"; "Currency Code")
            {
            }
            field("Purch Order"; PurchOrder_G)
            {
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
            }
            group(Advice)
            {
                Caption = 'Advice';
                field("Create Advice"; "Create Advice")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ShowMandatory = true;
                }
                field("Finish Advice"; "Finish Advice")
                {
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
                    Importance = Promoted;
                }
                field("Transport Methode Desc."; "Transport Methode Desc.")
                {
                }
                field("Transport Reference"; "Transport Reference")
                {
                    Importance = Promoted;
                }
                field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
                {
                }
                field("Port of Departure"; "Port of Departure")
                {
                }
                field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
                {
                }
                field("Port of Arrival"; "Port of Arrival")
                {
                }
                field("Bill of Lading No."; "Bill of Lading No.")
                {
                    Importance = Promoted;
                }
                field("Container Type"; "Container Type")
                {
                    Importance = Promoted;
                }
                field("Container No."; "Container No.")
                {
                    Importance = Promoted;
                }
                field("No. of Boxes"; "No. of Boxes")
                {
                }
                field("Type of shipment"; "Type of shipment")
                {
                }
                field("Unit Volume"; "Unit Volume")
                {
                }
                field(Weight; Weight)
                {
                }
                field("Customs Registration No."; "Customs Registration No.")
                {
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
                Provider = WhseReceiptLines;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control50792018; "Item Replenishment FactBox")
            {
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
                Caption = 'Statistics';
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
            action(Printjob)
            {
                Caption = 'Printjob';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Printjob List";
                RunPageLink = "Document Type" = CONST("Whs. Receipt"),
                                  "Source Document No." = FIELD("No.");
                RunPageView = SORTING("No.");
            }
        }

        addafter("Get Source Documents")
        {
            action("Assume Purch. Order/Advice")
            {
                Caption = 'Assume Purch. Order/Advice';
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
                Caption = 'Get items from order';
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
            action("Create Printjob")
            {
                Caption = 'Create Printjob';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PrintJobHeader_LT: Record Printjob;
                    CreatePrintJob_LC: Codeunit "Create Printjob";
                    CreatePrintjobQst: Label 'Would you like to create a printjob?';
                    PrintjobCreatedMsg: Label 'Printjob %1 created.', Comment = '%1';
                begin
                    if not Confirm(CreatePrintjobQst) then
                        exit;

                    Clear(CreatePrintJob_LC);
                    CreatePrintJob_LC.PrintjobFromWhsReceipt(PrintJobHeader_LT, Rec);
                    Message(PrintjobCreatedMsg, PrintJobHeader_LT."No.");
                end;
            }
            action("Create Ident Numbers")
            {
                Caption = 'Create Ident Numbers';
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
