page 5581062 "BET FN Package Preacquisition"
{
    Caption = 'Package Preacquisition';
    PageType = Card;
    SourceTable = "BET FN Package Preacqu. Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the document.';
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(Rec, xRec) then
                            CurrPage.Update(false);
                    end;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the number of the vendor that creates the packages.';
                    Importance = Additional;
                    Editable = VendorNoEditable;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the name of the vendor that creates the packages.';
                    Editable = false;
                }
                field("Quantity Type"; Rec."Quantity Type")
                {
                    ToolTip = 'Specifies the type of quantity that should be packaged.';
                    Visible = false;
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies from which order items should be packaged.';
                    Importance = Promoted;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the number of the item to pack.';
                    Importance = Promoted;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the number 2 of the item to pack.';
                    Importance = Additional;
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the description of the item to pack.';
                    Importance = Additional;
                    Editable = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the Unit of Measure Code of the items.';
                    Importance = Additional;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the status of the document.';
                    Importance = Promoted;
                    Editable = false;
                }
                field("Allow Overship"; Rec."Allow Overship")
                {
                    ToolTip = 'Specifies wheather overship of the package shipment is allowed or not.';
                    Importance = Additional;
                }
            }

            group(Defaults)
            {
                Caption = 'Defaults';

                field("Shipping Unit"; Rec."Shipping Unit")
                {
                    ToolTip = 'Specifies the format of the shipping unit or package.';
                }
                field(Lenght; Rec.Lenght)
                {
                    ToolTip = 'Specifies which default length the packages should have in cm.';
                }
                field(Width; Rec.Width)
                {
                    ToolTip = 'Specifies which default width the packages should have in cm.';
                }
                field(Height; Rec.Height)
                {
                    ToolTip = 'Specifies which default height the packages should have in cm.';
                }
                field("No. of Matrix Fields"; Rec."No. of Matrix Fields")
                {
                    ToolTip = 'Specifies how many size columns to represent in the matrix.';
                }
            }

            group(StatusInfo)
            {
                Caption = 'Status Information';
                Editable = false;

                field("Created From"; Rec."Created From")
                {
                    ToolTip = 'Specifies which user created the document.';
                }
                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the date the document was created.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ToolTip = 'Specifies the time the document was created.';
                }
                field("Finished From"; Rec."Finished From")
                {
                    ToolTip = 'Specifies which user finished the document.';
                }
                field("Finished Date"; Rec."Finished Date")
                {
                    ToolTip = 'Specifies the date the document was finished.';
                }
                field("Finished Time"; Rec."Finished Time")
                {
                    ToolTip = 'Specifies the time the document was finished.';
                }
            }

            part(Subpage; "BET FN Package Pre. Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }

        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ScanPage)
            {
                Caption = 'Package Scan';
                ToolTip = 'Opens a scan page to create warehouse receipt packages.';
                Image = BarCode;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    BETFNPackagePreScanMgt: Codeunit "BET FN Package Pre. Scan Mgt.";
                begin
                    BETFNPackagePreScanMgt.OpenScanPageFromPackageAcquisition(Rec);
                end;
            }

            action(AssingPurchOrders)
            {
                Caption = 'Assign Purchase Orders';
                ToolTip = 'Opens a list of all open purchase orders of the item to assign those to the package acquisition.';
                Image = Purchase;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNPackagePreMgt.AssignPurchaseOrders(Rec);
                end;
            }

            action(Matrix)
            {
                Caption = 'Matrix Input';
                ToolTip = 'Opens a matrix view to edit the package formats and quantities.';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    BETFNPackagePreMatrixMgt: Codeunit "BET FN Package Pre. Matrix Mgt";
                begin
                    BETFNPackagePreMatrixMgt.OpenMatrix(Rec);
                end;
            }

            action(CreateWhseReceiptPackages)
            {
                Caption = 'Create Whse. Receipt Packages';
                ToolTip = 'Creates the warehouse receipt packages based on the document information. The document is then completed.';
                Image = PostInventoryToGL;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNPackagePreMgt.CreateWhseReceiptPackages(Rec);
                end;
            }

            action(ReOpen)
            {
                Caption = 'Reopen';
                ToolTip = 'Resets the status of the document by undoing the last steps.';
                Image = ReOpen;
                trigger OnAction()
                begin
                    BETFNPackagePreMgt.ReOpen(Rec);
                end;
            }

            action(Finish)
            {
                Caption = 'Finish';
                ToolTip = 'Sets the status of the document to Finished if it has been edited by the scan page.';
                Image = Close;
                trigger OnAction()
                begin
                    BETFNPackagePreMgt.FinishDocument(Rec);
                end;
            }
        }

        area(Navigation)
        {
            action(PackagePrePurchOrders)
            {
                Caption = 'Purchase Orders';
                ToolTip = 'Opens a list of all purchase orders assigned to the document.';
                Image = OrderList;
                RunObject = page "BET FN Package Pre. P. Orders";
                RunPageLink = "Document No." = field("No.");
            }

            action(PackagePreUnitsSize)
            {
                Caption = 'Package Units per Size';
                ToolTip = 'Opens a list of all existing item sizes of the assigned purchase orders to specify the quantity per package unit.';
                Image = UnitOfMeasure;
                RunObject = page "BET FN Package Pre. Units";
                RunPageLink = "Document No." = field("No.");
            }

            action(PackagePreUnitsLot)
            {
                Caption = 'Package Units per Lot';
                ToolTip = 'Opens a list of all existing item lots of the assigned purchase orders to specify the no. of lots per package unit.';
                Image = Lot;
                Visible = false;
                RunObject = page "BET FN Package Pre. Lots";
                RunPageLink = "Document No." = field("No.");
            }

            action(PackagePreVariants)
            {
                Caption = 'Variants';
                ToolTip = 'Opens a list of all existing item variants of the assigned purchase orders.';
                Image = ItemVariant;
                RunObject = page "BET FN Package Pre. Variants";
                RunPageLink = "Document No." = field("No.");
            }

            action(PackagePreInternalPackages)
            {
                Caption = 'Internal Packages';
                ToolTip = 'Opens a list of the used package dimensions in the document.';
                Image = Item;
                RunObject = page "BET FN Package Pre. Int. P.";
                RunPageLink = "Document No." = field("No.");
            }

            action(WhseReceiptPackages)
            {
                Caption = 'Whse. Receipt Packages';
                ToolTip = 'Opens a list of assigned warehouse receipt packages.';
                Image = CopyItem;
                RunObject = page "BET FN Whse. Receipt Packages";
                RunPageLink = "Package Preacquisition No." = field("No.");
            }
        }

        area(Reporting)
        {
            action(PrintPackageLabels)
            {
                Caption = 'Print Package Labels';
                ToolTip = 'Prints the package label for all warehouse receipt packages assigned to the document.';
                Image = PrintCover;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    BETFNPackagePreMgt.PrintWhseRcptPackageLabels(Rec);
                end;
            }
        }
    }

    var
        BETFNPackagePreMgt: Codeunit "BET FN Package Pre. Mgt.";
        VendorNoEditable: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        if UserSetup."BET FN Vendor No." <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetRange("Vendor No.", UserSetup."BET FN Vendor No.");
            Rec.FilterGroup(0);
        end;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable();
    end;

    local procedure SetEditable()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        VendorNoEditable := UserSetup."BET FN Vendor No." = '';
    end;
}
