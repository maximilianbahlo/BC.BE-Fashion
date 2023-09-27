/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
page 5407804 "BET FN Inventory Matrix Rstkg"
{
    // //TODO
    // //Timer aus alter Version - prüfen ob Funktionalität notwendig
    // //Prüfen subpage temporär

    Caption = 'Inventory Matrix Restacking';
    PageType = Document;
    SourceTable = Item;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                group(Control5079202)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Editable = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Editable = false;
                    }
                    field("Item Category Code"; Rec."Item Category Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Code.';
                        Editable = false;
                    }
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor No.';
                        Editable = false;
                    }
                    field("Vendor Item No."; Rec."Vendor Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Item No.';
                        Editable = false;
                    }
                    field("Lines Existing"; LinesExisting_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if lines are existing.';
                        Caption = 'Lines Existing (F9)';
                        Editable = false;
                    }
                    field("Restacking Quantity"; Restacking_Quantity)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Restacking Quantity.';
                        Caption = 'Current Quantity';

                        trigger OnValidate()
                        begin
                            CurrPage.MatrixSub.Page.SetRestacking(Restacking_Type, Restacking_Quantity);
                        end;
                    }
                }
                group(Control5079227)
                {
                    ShowCaption = false;
                    field("Colour Filter Text"; ColourFilterText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour Filter.';
                        Caption = 'Colourfilter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ColoursAssigned_LT: Record "BET FN Colours Assigned";
                        begin
                            ColoursAssigned_LT.Reset();
                            ColoursAssigned_LT.SetRange("Item No.", Rec."No.");
                            if not (Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK) then
                                exit(false)
                            else
                                if Text = '' then
                                    Text := ColoursAssigned_LT."Colour Code"
                                else
                                    Text := Text + '|' + ColoursAssigned_LT."Colour Code";
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Rec.SetFilter("BET FN Colour Filter", ColourFilterText_G);
                            ColourFilterText_G := Rec.GetFilter("BET FN Colour Filter");
                            UpdateMatrix();
                        end;
                    }
                    field("Size Run Filter Text"; SizeRunFilterText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run Filter.';
                        Caption = 'Size Run Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
                        begin
                            SizeRunsAssigned_LT.Reset();
                            SizeRunsAssigned_LT.SetCurrentKey("Item No.");
                            SizeRunsAssigned_LT.SetRange("Item No.", Rec."No.");
                            if not (Page.RunModal(0, SizeRunsAssigned_LT) = Action::LookupOK) then
                                exit(false)
                            else
                                if Text = '' then
                                    Text := SizeRunsAssigned_LT."Size Run"
                                else
                                    Text := Text + '|' + SizeRunsAssigned_LT."Size Run";
                            exit(true);
                        end;

                        trigger OnValidate()
                        begin
                            Rec.SetFilter("BET FN Size Run Filter", SizeRunFilterText_G);
                            SizeRunFilterText_G := Rec.GetFilter("BET FN Size Run Filter");
                            UpdateMatrix();
                        end;
                    }
                    field("Date Filter Text"; DateFilterText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Filter for Purchase Orders.';
                        Caption = 'Date Filter Purchase Orders';

                        trigger OnValidate()
                        begin
                            Rec.SetFilter("Date Filter", DateFilterText_G);
                            DateFilterText_G := Rec.GetFilter("Date Filter");
                            if ShowPurchase_G then
                                UpdateMatrix();
                        end;
                    }
                    field("Show Inventory"; ShowInventory_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the inventory will be shown.';
                        Caption = 'Inventory';
                    }
                    field(Inventory; Rec.Inventory)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Inventory.';
                    }
                    field("Show Sale"; ShowSale_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the sales will be shown.';
                        Caption = 'Sale';

                        trigger OnValidate()
                        begin
                            UpdateMatrix();
                        end;
                    }
                    field("Sales (Qty.)"; Rec."Sales (Qty.)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of sales.';
                    }
                    field("Show Purchase Order"; ShowPurchaseOrder_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if purchase orders will be shown.';
                        Caption = 'Purchase Order';

                        trigger OnValidate()
                        begin
                            UpdateMatrix();
                        end;
                    }
                    field("Qty. on Purch. Order"; Rec."Qty. on Purch. Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity in purchase orders.';
                    }
                }
            }
            part(MatrixSub; "BET FN Invt Mtx Subp Rstkg")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
            }
            group(Lieferdaten)
            {
                group(Control5079225)
                {
                    ShowCaption = false;
                    field("First Shipment"; FirstShipment)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the date of the First Shipment.';
                        Caption = 'First Shipment';
                        Editable = false;
                    }
                    field("First Shipped Qty."; FirstShippedQty)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of the First Shipment.';
                        Caption = 'Qty. First Shipment';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("Last Shipment"; LastShipment)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the date of the Last Shipment.';
                        Caption = 'Last Shipment';
                        Editable = false;
                    }
                    field("Last Shipped Qty."; LastShippedQty)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quantity of the Last Shipment.';
                        Caption = 'Qty. Last Shipment';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
                group(Control5079226)
                {
                    ShowCaption = false;
                    field("Next Shipment"; NextShipment)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the date of the Next Shipment.';
                        Caption = 'Next Shipment';
                        Editable = false;
                    }
                    field("Purch Qty."; PurchQty)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quantity of the Next Shipment.';
                        Caption = 'Qty. Next Shipment';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
            }
        }
        area(factboxes)
        {
            // part(AttachmentPreviewPart; "Attachment Preview Part")
            // {
            //    ApplicationArea = All;
            //     Caption = 'Preview';
            //     Provider = MatrixSub;
            //     SubPageLink = "Item Filter" = FIELD("Item No."),
            //                   "Colour Filter" = FIELD(Colour);
            // }
            part(ItemPicturePart; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = MatrixSub;
                SubPageLink = "No." = FIELD("Item No.");
                SubPageView = SORTING("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = MatrixSub;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field(Colour);
            }
            part(Control5079240; "BET FN Fashion Item Dtl Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No."),
                              "Date Filter" = FIELD("Date Filter"),
                              "Global Dimension 1 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = FIELD("Global Dimension 1 Filter"),
                              "Location Filter" = FIELD("Location Filter"),
                              "Drop Shipment Filter" = FIELD("Drop Shipment Filter"),
                              "Bin Filter" = FIELD("Bin Filter"),
                              "Variant Filter" = FIELD("Variant Filter"),
                              "Lot No. Filter" = FIELD("Lot No. Filter"),
                              "Serial No. Filter" = FIELD("Serial No. Filter");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(UpdateMatrixAction)
            {
                ApplicationArea = All;
                Caption = 'Update Inventory Matrix';
                Tooltip = 'Update Inventory Matrix';
                Image = Refresh;

                trigger OnAction()
                begin
                    CurrPage.MatrixSub.Page.CallInventoryMatrixCreation(Rec, ShowSale_G, ShowPurchase_G);
                end;
            }
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Tooltip = 'Statistics';
                Image = Statistics;
                ShortCutKey = 'F7';

                trigger OnAction()
                var
                    RestackingStatistics_LP: Page "BET FN Restacking Statistics";
                begin
                    RestackingStatistics_LP.Run();
                end;
            }
            group(Release)
            {
                Caption = 'Release';
                action(ReleasePrint)
                {
                    ApplicationArea = All;
                    Caption = 'Release and Print';
                    Tooltip = 'Release and Print';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    var
                        RegistrationNo_L: Code[20];
                    begin
                        if CurrPage.MatrixSub.Page.RegRestacking(Rec."No.", RegistrationNo_L) then begin
                            Commit();
                            CurrPage.MatrixSub.Page.PrintRegInventoryMatrix(false, RegistrationNo_L);
                        end;
                    end;
                }
                action(ReleaseMail)
                {
                    ApplicationArea = All;
                    Caption = 'Release and Send Mail';
                    Tooltip = 'Release and Send Mail';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    var
                        RegistrationNo_L: Code[20];
                    begin
                        if CurrPage.MatrixSub.Page.RegRestacking(Rec."No.", RegistrationNo_L) then begin
                            Commit();
                            CurrPage.MatrixSub.Page.PrintRegInventoryMatrix(true, RegistrationNo_L);
                        end;
                    end;
                }
            }
        }
        area(navigation)
        {
            action(RegRestocking)
            {
                ApplicationArea = All;
                Caption = 'reg. Restockings';
                Tooltip = 'Show Reg. Inv. Restacking Lines';
                Image = RegisteredDocs;

                trigger OnAction()
                var
                    RegInvRestackingLines_LT: Record "BET FN Regd Invt Rstkg Lns";
                begin
                    RegInvRestackingLines_LT.Reset();
                    RegInvRestackingLines_LT.SetCurrentKey("User ID");
                    RegInvRestackingLines_LT.SetRange("User ID", UserId());
                    Page.RunModal(0, RegInvRestackingLines_LT);
                end;
            }
        }
        area(reporting)
        {
            action(Preview)
            {
                ApplicationArea = All;
                Caption = 'Preview';
                Tooltip = 'Preview';
                Image = "Report";

                trigger OnAction()
                var
                    InventoryMatrixRestacking_LT: Record "BET FN Inventory Matrix Rstkg";
                begin
                    InventoryMatrixRestacking_LT.PrintInventoryMatrix(false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(UpdateMatrixAction_Promoted; UpdateMatrixAction)
                {
                }
                actionref(Statistics_Promoted; Statistics)
                {
                }
                actionref(ReleasePrint_Promoted; ReleasePrint)
                {
                }
                actionref(ReleaseMail_Promoted; ReleaseMail)
                {
                }
                actionref(RegRestocking_Promoted; RegRestocking)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(Preview_Promoted; Preview)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if (Rec."No." <> xRec."No.") or (Rec."No. 2" <> xRec."No. 2") then begin
            Rec.SetRange("BET FN Size Run Filter");
            Rec.SetRange("BET FN Colour Filter");
        end;

        if (Rec."No." <> xRec."No.") or UpdateMatrix_G then begin
            CurrPage.MatrixSub.Page.CallInventoryMatrixCreation(Rec, ShowSale_G, ShowPurchaseOrder_G);
            UpdateMatrix_G := false;
        end;


        FirstShipment := 0D;
        LastShipment := 0D;

        FirstShippedQty := 0;

        FashionEntry.Reset();
        FashionEntry.SetCurrentKey("Item No.", "Entry Type", "Posting Date");
        FashionEntry.SetRange("Item No.", Rec."No.");
        FashionEntry.SetRange("Entry Type", FashionEntry."Entry Type"::Purchase);
        if not FashionEntry.IsEmpty() then begin
            FashionEntry.FindFirst();
            FirstShipment := FashionEntry."Posting Date";
            FashionEntry.FindLast();
            LastShipment := FashionEntry."Posting Date";
        end;
        if FirstShipment <> 0D then begin
            FashionEntry.SetRange(FashionEntry."Posting Date", FirstShipment);
            FirstShippedQty := 0;
            FashionEntry.CalcSums(Quantity);
            FirstShippedQty := FashionEntry.Quantity;
        end;

        if LastShipment <> 0D then begin
            FashionEntry.SetRange(FashionEntry."Posting Date", LastShipment);
            LastShippedQty := 0;
            FashionEntry.CalcSums(Quantity);
            LastShippedQty := FashionEntry.Quantity;
        end;
        FashionEntry.SetRange(FashionEntry."Posting Date");


        PurchaseLine.SetCurrentKey(
        "Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "Expected Receipt Date", "Outstanding Quantity"); //BEDAV LOS 07.01.11

        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", Rec."No.");

        PurchaseLine.SetFilter("Outstanding Quantity", '>0');

        if Rec.GetFilter("BET FN Size Run Filter") <> '' then
            PurchaseLine.SetFilter("BET FN Size Run", Rec.GetFilter("BET FN Size Run Filter"));
        if Rec.GetFilter("BET FN Sizes Filter") <> '' then
            PurchaseLine.SetFilter("BET FN Size", Rec.GetFilter("BET FN Sizes Filter"));
        if PurchaseLine.FindFirst() then //BEDAV LOS 07.01.11 statt Find('-')
            NextShipment := PurchaseLine."Expected Receipt Date"
        else
            NextShipment := 0D;


        PurchQty := 0;
        if not PurchaseLine.IsEmpty() then begin //BEDAV LOS 07.01.11
            PurchaseLine.FindFirst();
            NextShipment := PurchaseLine."Expected Receipt Date";
            PurchaseLine.SetRange(PurchaseLine."Document No.", PurchaseLine."Document No.");
            PurchaseLine.CalcSums("Outstanding Quantity");
            PurchQty := PurchaseLine."Outstanding Quantity";
        end else
            NextShipment := 0D;

        //TODO Prüfen, was das soll
        //CurrForm.SubForm.FORM.InitShapes;
        //if (GETPOSITION <> ItemPosition_GT.GetPosition()) and CurrPage.ACTIVE then begin
        /*
        if (GETPOSITION <> ItemPosition_GT.GetPosition()) then begin
          LinesCalculated_G := false;
          ItemPosition_GT.SetPosition(GETPOSITION);
        end;
        */

        UpdateLinesExisting();

    end;

    trigger OnClosePage()
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
        DiscardChangesQst: Label '%1 found for %2 %3. Discard changes?', Comment = '%1 %2 %3';
        PrintsFoundDiscardChangesQst: Label 'Already printed %1 found for %2 %3. Really discard changes?', Comment = '%1 %2 %3';
    begin
        UpdateLinesExisting();
        if LinesExisting_G then
            if Confirm(DiscardChangesQst, false, InvRestackingLines_LT.TableCaption(), InvRestackingLines_LT.FieldCaption("User ID"), UserId()) then begin
                InvRestackingLines_LT.Reset();
                InvRestackingLines_LT.SetRange("User ID", UserId());
                InvRestackingLines_LT.SetFilter("First Printing Date", '<>%1', 0D);
                if not InvRestackingLines_LT.IsEmpty() then begin
                    if Confirm(PrintsFoundDiscardChangesQst, false, InvRestackingLines_LT.TableCaption(), InvRestackingLines_LT.FieldCaption("User ID"), UserId()) then begin
                        InvRestackingLines_LT.Reset();
                        InvRestackingLines_LT.SetRange("User ID", UserId());
                        InvRestackingLines_LT.DeleteAll();
                    end;
                end else begin
                    InvRestackingLines_LT.Reset();
                    InvRestackingLines_LT.SetRange("User ID", UserId());
                    InvRestackingLines_LT.DeleteAll();
                end;
            end;
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        Restacking_Quantity := 1;
        CurrPage.MatrixSub.Page.SetRestacking(Restacking_Type, Restacking_Quantity);
        ShowInventory_G := true;
        
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        FashionEntry: Record "Item Ledger Entry";
        PurchaseLine: Record "Purchase Line";
        FirstShippedQty: Decimal;
        LastShippedQty: Decimal;
        PurchQty: Decimal;
        FirstShipment: Date;
        LastShipment: Date;
        NextShipment: Date;
        ColourFilterText_G: Text[30];
        SizeRunFilterText_G: Text[30];
        DateFilterText_G: Text[60];
        ShowInventory_G: Boolean;
        ShowSale_G: Boolean;
        ShowPurchase_G: Boolean;
        ShowPurchaseOrder_G: Boolean;
        Restacking_Type: Option Deliver,Receive;
        Restacking_Quantity: Integer;
        // LinesCalculated_G: Boolean;
        // ItemPosition_GT: Record Item;
        LinesExisting_G: Boolean;
        UpdateMatrix_G: Boolean;
        UseAssignedColours: Boolean;

    procedure UpdateLinesExisting()
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
    begin
        InvRestackingLines_LT.Reset();
        InvRestackingLines_LT.SetRange("User ID", UserId());
        LinesExisting_G := not InvRestackingLines_LT.IsEmpty();
    end;

    local procedure UpdateMatrix()
    begin
        UpdateMatrix_G := true;
        CurrPage.Update(false);
    end;
}

