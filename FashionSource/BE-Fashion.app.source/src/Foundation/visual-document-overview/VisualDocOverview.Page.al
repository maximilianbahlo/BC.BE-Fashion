namespace BeTerna.Fashion.Foundation.VisualDocOverview;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;

page 5594138 "Visual Doc. Overview"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Visual Doc. Buffer";
    SourceTableTemporary = true;
    SourceTableView = sorting("Sequence No.") order(ascending);
    Extensible = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    InstructionalText = 'This page provides a visual overview of the related document. Please use tiles or tall tiles for optimal experience.';

    layout
    {
        area(Content)
        {
            field(SortingBy; SortingBy)
            {
                Caption = 'Sorting By';
                ToolTip = 'Specifies the sorting criteria for the visual document overview.';

                trigger OnValidate()
                var
                    VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                begin
                    CurrPage.Close();
                    VisualDocMgt.ShowVisualDocOverview(Rec."Source Type", Rec."Source SubType", Rec."Source No.", SortingBy); // Reopens the overview with the new sorting - no other option to update sorting of tiles
                end;
            }

            repeater(Overview)
            {
                Editable = false;
                FreezeColumn = "Colour Text";

                field("Text"; Rec."Text")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Colour Text"; Rec."Colour Description")
                {
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                }
                field("Outst. Quantity (Base)"; Rec."Outst. Quantity (Base)")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Outst. Amount"; Rec."Outst. Amount")
                {
                }
                field(Brand; Rec.Brand)
                {
                }
                field("Collection Code"; Rec."Collection Code")
                {
                }
                field("Division Code"; Rec."Division Code")
                {
                }
                field("Main Waregroup Code"; Rec."Main Waregroup Code")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Shpt./Rcpt. Date"; Rec."Shpt./Rcpt. Date")
                {
                }
                field("Statistic Colour"; Rec."Statistic Colour")
                {
                }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            group(Analysis)
            {
                Caption = 'Analysis';
                action(InventoryMatrix)
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matrix';
                    ToolTip = 'Inventory Matrix';
                    Image = ItemTrackingLines;
                    Scope = Repeater;

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenItemsByColoursAndSizes(Rec);
                    end;
                }

                action(OpenAvailability)
                {
                    Caption = 'Open Availability';
                    ToolTip = 'Opens the availability of the item shown in the selected line.';
                    Image = InventoryCalculation;
                    Scope = Repeater;

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenAvailability(Rec);
                    end;
                }

                action(AdvInvtInformation)
                {
                    Caption = 'Advanced Inventory Information';
                    ToolTip = 'Opens the advanced inventory information of the item shown in the selected line.';
                    Image = ItemTracing;
                    Scope = Repeater;

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenAdvancedInventoryInformation(Rec);
                    end;
                }
            }

        }

        area(Navigation)
        {
            group(MasterData)
            {
                Caption = 'Master Data';

                action(OpenItemCard)
                {
                    Caption = 'Open Item Card';
                    ToolTip = 'Opens the item card of the item shown in the selected line.';
                    Image = Item;
                    Scope = Repeater;

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenItemCard(Rec);
                    end;
                }
            }

            group(Documents)
            {
                Caption = 'Documents';

                action(PurchOrders)
                {
                    Caption = 'Purchase Orders';
                    Image = Document;
                    Scope = Repeater;
                    ToolTip = 'View a list of ongoing purchase orders for the item.';

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenPurchaseOrders(Rec);
                    end;
                }

                action(PurchReceipts)
                {
                    Caption = 'Purchase Receipts';
                    Image = Document;
                    Scope = Repeater;
                    ToolTip = 'View a list of ongoing purchase receipts for the item.';

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenPurchaseReceipts(Rec);
                    end;
                }

                action(PurchInvoices)
                {
                    Caption = 'Purchase Invoices';
                    Image = Document;
                    Scope = Repeater;
                    ToolTip = 'View a list of ongoing purchase invoices for the item.';

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenPurchaseInvoices(Rec);
                    end;
                }

                action(SalesOrders)
                {
                    Caption = 'Sales Orders';
                    Image = Document;
                    Scope = Repeater;
                    ToolTip = 'View a list of ongoing orders for the item.';

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenSalesOrders(Rec);
                    end;
                }

                action(SalesShipments)
                {
                    Caption = 'Sales Shipments';
                    Image = Document;
                    Scope = Repeater;
                    ToolTip = 'View a list of ongoing sales shipments for the item.';

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenSalesShipments(Rec);
                    end;
                }

                action(SalesInvoices)
                {
                    Caption = 'Sales Invoices';
                    Image = Document;
                    Scope = Repeater;
                    ToolTip = 'View a list of ongoing sales invoices for the item.';

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        VisualDocMgt.OpenSalesInvoices(Rec);
                    end;
                }
            }
        }

        area(Processing)
        {
            group(DocumentActions)
            {
                Caption = 'Document Actions';

                action(CancelPosition)
                {
                    Caption = 'Cancel Position';
                    ToolTip = 'Cancels the position shown in the selected line.';
                    Image = Cancel;
                    Enabled = CancelEnabled;
                    Visible = CancelEnabled;
                    Scope = Repeater;

                    trigger OnAction()
                    var
                        VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    begin
                        CurrPage.Close();
                        VisualDocMgt.CancelPosition(Rec, SortingBy); // Cancels the selected position and recalculates the overview
                    end;
                }
            }
        }

        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(CancelPosition_Promoted; CancelPosition) { }
                actionref(InventoryMatrix_Promoted; InventoryMatrix) { }
                actionref(OpenAvailability_Promoted; OpenAvailability) { }
                actionref(AdvancedInventoryInformation_Promoted; "AdvInvtInformation") { }
            }

            group(Category_Category4)
            {
                Caption = 'Master Data';

                actionref(OpenItemCard_Promoted; OpenItemCard) { }
            }

            group(Category_Category5)
            {
                Caption = 'Documents';

                actionref(PurchaseOrders_Promoted; PurchOrders) { }
                actionref(PurchaseReceipts_Promoted; PurchReceipts) { }
                actionref(PurchaseInvoices_Promoted; PurchInvoices) { }
                actionref(SalesOrders_Promoted; SalesOrders) { }
                actionref(SalesShipments_Promoted; SalesShipments) { }
                actionref(SalesInvoices_Promoted; SalesInvoices) { }
            }
        }
    }

    var
        SortingBy: Enum "Visual Doc. Sorting By";
        CancelEnabled: Boolean;

    trigger OnOpenPage()
    var
        DocumentVisualizationLbl: Label 'Document Visualization';
    begin
        CurrPage.Caption := DocumentVisualizationLbl + ' - ' + Rec."Source No.";
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CancelEnabled := Rec."Source Type" in [Database::"Sales Line", Database::"Purchase Line"];
    end;

    internal procedure SetSortingBy(SortingByValue: Enum "Visual Doc. Sorting By")
    begin
        SortingBy := SortingByValue;
    end;

    internal procedure FillBuffer(var VisualDocBuffer: Record "Visual Doc. Buffer")
    begin
        Rec.Copy(VisualDocBuffer, true);
    end;
}