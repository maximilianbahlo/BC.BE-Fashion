/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079233 "BET FN Warehouse Receipt Ext" extends "Warehouse Receipt"
{
    layout
    {
        addafter("Document Status")
        {
            field("Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Type.';
            }
            field("Destination No."; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
                ShowMandatory = true;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Name.';
            }
            field("Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Code.';
            }
            field("Currency Code"; Rec."BET FN Currency Code")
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
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    WarehouseReceiptFunctions_LC.LookUpPurchOrder_FN(Rec, PurchOrder_G);
                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                end;

                trigger OnValidate()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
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
            field("Vendor Invoice No."; Rec."BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Invoice No.';
            }
            group(Advice)
            {
                Caption = 'Advice';
                field("Create Advice"; Rec."BET FN Create Advice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an advice will be created.';
                }
                field("Expected Receipt Date"; Rec."BET FN Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    ShowMandatory = true;
                }
                field("Finish Advice"; Rec."BET FN Finish Advice")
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
                field("Transport Method"; Rec."BET FN Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                    Importance = Promoted;
                }
                field("Transport Method Desc."; Rec."BET FN Transport Method Desc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description of the Transport Method.';
                }
                field("Transport Reference"; Rec."BET FN Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                    Importance = Promoted;
                }
                field("Est. Time of Departure ETD"; Rec."BET FN Estimated Time Of Dep")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; Rec."BET FN Port Of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("Estimated Time of Arrival ETA"; Rec."BET FN Estimated Time Of Arriv")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Port of Arrival"; Rec."BET FN Port Of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("Bill of Lading No."; Rec."BET FN Bill Of Freight No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                    Importance = Promoted;
                }
                field("Container Type"; Rec."BET FN Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                    Importance = Promoted;
                }
                field("Container No."; Rec."BET FN Container No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                    Importance = Promoted;
                }
                field("No. of Boxes"; Rec."BET FN No Of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; Rec."BET FN Type Of Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; Rec."BET FN Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field(Weight; Rec."BET FN Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; Rec."BET FN Customers Regn No")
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
            part(Control5079217; "BET FN Item Picture Part")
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
            action("BET FN Statistics")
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
                    WhseDocStatistics_LP: Page "BET FN Warehouse Doc Stats";
                begin
                    WhseDocStatistics_LP.CallCalculateValues(Rec."No.", Database::"Warehouse Receipt Header");
                    WhseDocStatistics_LP.RunModal();
                end;
            }
        }

        addafter("Posted &Whse. Receipts")
        {
            action("BET FN Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintChecklistReport;
                RunObject = Page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = CONST(7316),
                                  "Source No." = FIELD("No.");
                ToolTip = 'Shows all label print jobs that were created from this warehouse receipt.';
            }
        }

        addafter("Get Source Documents")
        {
            action("BET FN Purchase Order Advice")
            {
                ApplicationArea = All;
                Caption = 'Receive Purch. Order/Advice';
                Tooltip = 'Receive Purch. Order/Advice';
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    WarehouseReceiptFunctions_LC.GetSourceDocument_FN(Rec, PurchOrder_G);
                end;
            }
            action("BET FN Get Items From Order")
            {
                ApplicationArea = All;
                Caption = 'Get items from order';
                Tooltip = 'Get items from order';
                Image = GetLines;
                ShortCutKey = 'Shift+F11';

                trigger OnAction()
                var
                    WarehouseReceiptFunctions_LC: Codeunit "BET FN Warehouse Receipt Funcs";
                begin
                    WarehouseReceiptFunctions_LC.GetOrderLines_FN(Rec);
                end;
            }
        }

        addafter(CalculateCrossDock)
        {
            action("BET FN Create Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Jobs';
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the warehouse receipt will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
                begin
                    // beterna THK 17.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromWarehouseReceipt(Rec, false, false, false, true);
                end;
            }
            action("BET FN Create Identification Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create Ident Numbers';
                Tooltip = 'Create Ident Numbers';
                Image = CreateSerialNo;

                trigger OnAction()
                var
                    IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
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
        if Rec."No." <> xRec."No." then
            PurchOrder_G := '';
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        PurchOrder_G := '';
    end;

    var
        PurchOrder_G: Code[20];
}
