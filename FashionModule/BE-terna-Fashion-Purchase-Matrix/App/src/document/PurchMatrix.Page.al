namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.DistributeByWeightStep;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using System.Diagnostics;
using System.Utilities;

page 5618873 "Purch Matrix"
{
    ApplicationArea = All;
    Caption = 'Purchase Order Matrix';
    DataCaptionExpression = '';
    PageType = Card;
    SourceTable = "Purch Matrix Header";
    SourceTableTemporary = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = None;
    Extensible = true;
    Permissions =
        tabledata Item = R,
        tabledata "Purch Matrix Header" = RM;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                group(ItemData)
                {
                    ShowCaption = false;

                    field("Item Information"; ItemInformation)
                    {
                        Caption = 'Item';
                        ToolTip = 'Specifies Item No. and Description.';
                        Editable = false;
                        trigger OnDrillDown()
                        var
                            Item: Record Item;
                            POMErrorHelper: Codeunit "POM Error Helper";
                        begin
                            if not Item.Get(Rec."Item No.") then
                                POMErrorHelper.ThrowItemNotFoundError(Rec."Item No.");
                            Item.SetRecFilter();
                            Page.Run(Page::"Item Card", Item);
                        end;
                    }
                    field(Colour; Rec.Colour)
                    {
                        Caption = 'Colour';
                        ToolTip = 'Specifies the Colour for filtering the matrix.';
                        Editable = not Rec."Matrix Recording by Sliding";

                        trigger OnValidate()
                        begin
                            this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, TempPurchMatrixHeader);
                            CurrPage.PurchOrderItemLotMatrix.Page.SetPurchMatrixHeaderTable(TempPurchMatrixHeader);
                        end;
                    }
                    field("Season Code"; Rec."Season Code")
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

                    field("Brand Code"; Rec."Brand Code")
                    {
                    }
                }
                group(Information)
                {
                    ShowCaption = false;
                    field("Distribution Direction"; Rec."Distribution Direction")
                    {
                        Editable = false;
                    }
                    field("Matrix Recording Type"; Rec."Matrix Recording Type")
                    {
                        Editable = false;
                    }
                }

                group(Distribution)
                {
                    ShowCaption = false;
                    Visible = DistributionVisible;

                    field("Distribution Type"; TempPurchMatrixHeader."Distribution Type")
                    {
                        CaptionClass = Rec.FieldCaption("Distribution Type");

                        trigger OnValidate()
                        begin
                            this.SaveDistributionData(TempPurchMatrixHeader);
                        end;
                    }

                    field("Distribution %"; TempPurchMatrixHeader."Distribution %")
                    {
                        CaptionClass = Rec.FieldCaption("Distribution %");
                        BlankZero = true;

                        trigger OnValidate()
                        begin
                            this.SaveDistributionData(TempPurchMatrixHeader);
                        end;
                    }
                }
            }

            part(PurchOrderItemLotMatrix; "Purch Order Item Lot Matrix")
            {
                SubPageLink = "Source Type" = field("Source Type"),
                              "Source No." = field("Source No."),
                              "Item No." = field("Item No."),
                              Colour = field(Colour);
                Visible = Rec."Matrix Recording Type" = Rec."Matrix Recording Type"::"Item Lot";
            }
            part(PurchOrderItemSizeMatrix; "Purch Order Item Size Matrix")
            {
                SubPageLink = "Source Type" = field("Source Type"),
                                          "Source No." = field("Source No."),
                                          "Item No." = field("Item No."),
                                          Colour = field(Colour);

                Visible = DefaultLotFactboxVisible;
                UpdatePropagation = Both;
            }
        }
        area(FactBoxes)
        {
            part(ItemLotFactbox; "Item Lot Factbox")
            {
                SubPageLink = "Item No." = field("Item No.");
                Visible = Rec."Matrix Recording Type" = Rec."Matrix Recording Type"::"Item Lot";
            }

            part(DefaultLotFactbox; "Default Lot Factbox")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = DefaultLotFactboxVisible;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(MatrixHeaders)
            {
                Caption = 'Matrix Headers';
                ToolTip = 'Shows the Matrix Headers.';
                Image = Documents;

                trigger OnAction()
                begin
                    Page.Run(Page::"Purch Matrix Headers", this.TempPurchMatrixHeader);
                end;
            }
            action(MatrixLines)
            {
                Caption = 'Matrix Lines';
                ToolTip = 'Shows the Matrix Lines.';
                Image = Line;

                trigger OnAction()
                begin
                    Page.Run(Page::"Purch Matrix Lines", this.TempPurchMatrixLine);
                end;
            }

            action(MatrixEntries)
            {
                Caption = 'Matrix Entries';
                ToolTip = 'Shows the Matrix Entries.';
                Image = Entries;

                trigger OnAction()
                begin
                    Page.Run(Page::"Purchase Order Matrix Entries", this.TempPurchaseOrderMatrixEntry);
                end;
            }
        }

        area(Processing)
        {
            action("Save Changes")
            {
                Caption = 'Save Changes';
                ToolTip = 'Save Changes.';
                Image = Approve;

                trigger OnAction()
                var
                    SaveChangesSuccessfulMsg: Label 'Changes saved successfully.';
                begin
                    case Rec."Matrix Recording Type" of
                        Rec."Matrix Recording Type"::"Item Lot":
                            PurchaseOrderMatrixItemLot.TakeOverMatrixEntriesIntoPurchaseOrder(Rec, this.TempPurchaseOrderMatrixEntry);
                        Rec."Matrix Recording Type"::"Size Run Horizontal",
                        Rec."Matrix Recording Type"::"Size Run Vertical":
                            PurchaseOrderMatrixItemSize.TakeOverMatrixEntriesIntoPurchaseOrder(Rec, this.TempPurchaseOrderMatrixEntry);
                    end;

                    this.PurchaseOrderMatrixMgt.CreatePurchMatrixHeaders(Rec, this.TempPurchMatrixHeader);
                    this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, TempPurchMatrixHeader);
                    this.PurchaseOrderMatrixMgt.CreatePurchMatrixLines(Rec, this.TempPurchMatrixLine);
                    this.PurchaseOrderMatrixMgt.CreatePurchMatrixEntries(Rec, this.TempPurchaseOrderMatrixEntry);
                    this.PurchaseOrderMatrixMgt.ClearChangelog(TempChangeLogEntry);

                    Message(SaveChangesSuccessfulMsg);
                end;
            }

            group(Locations)
            {
                Caption = 'Locations';
                action("Get Locations")
                {
                    Caption = 'Get Locations';
                    ToolTip = 'Get locations for distribution.';
                    Image = AddToHome;

                    trigger OnAction()
                    begin
                        case Rec."Matrix Recording Type" of
                            Rec."Matrix Recording Type"::"Item Lot":
                                begin
                                    if not this.PurchaseOrderMatrixItemLot.GetLocations(Rec, this.TempDate, this.TempLocation, false) then
                                        exit;

                                    this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(Rec, '', '', this.TempPurchaseOrderMatrixEntry);
                                    this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, TempPurchMatrixHeader);
                                    CurrPage.PurchOrderItemLotMatrix.Page.SetPurchMatrixHeaderTable(TempPurchMatrixHeader);
                                    this.PurchaseOrderMatrixItemLot.GenerateMatrixLines(Rec, this.TempDate, this.TempLocation, TempPurchMatrixLine);

                                    PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
                                    CurrPage.PurchOrderItemLotMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                end;

                            Rec."Matrix Recording Type"::"Size Run Horizontal", Rec."Matrix Recording Type"::"Size Run Vertical":
                                begin
                                    if not this.PurchaseOrderMatrixItemSize.GetLocations(Rec, this.TempDate, this.TempLocation, false) then
                                        exit;

                                    this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(Rec, '', '', this.TempPurchaseOrderMatrixEntry);
                                    this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, this.TempPurchMatrixHeader);
                                    CurrPage.PurchOrderItemSizeMatrix.Page.SetPurchMatrixHeaderTable(this.TempPurchMatrixHeader);
                                    this.PurchaseOrderMatrixItemSize.GenerateMatrixLines(Rec, this.TempDate, this.TempLocation, this.TempPurchMatrixLine, this.TempItemVariant);

                                    PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
                                    CurrPage.PurchOrderItemSizeMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                end;
                        end;
                    end;
                }

                action("Get Location Group")
                {
                    Caption = 'Get Location Group';
                    ToolTip = 'Gets the locations of a location group for distribution.';
                    Image = GetLines;

                    trigger OnAction()
                    begin
                        case Rec."Matrix Recording Type" of
                            Rec."Matrix Recording Type"::"Item Lot":
                                begin
                                    if not this.PurchaseOrderMatrixItemLot.GetLocations(Rec, this.TempDate, this.TempLocation, true) then
                                        exit;

                                    this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(Rec, '', '', this.TempPurchaseOrderMatrixEntry);
                                    this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, TempPurchMatrixHeader);
                                    CurrPage.PurchOrderItemLotMatrix.Page.SetPurchMatrixHeaderTable(TempPurchMatrixHeader);
                                    this.PurchaseOrderMatrixItemLot.GenerateMatrixLines(Rec, this.TempDate, this.TempLocation, TempPurchMatrixLine);

                                    PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
                                    CurrPage.PurchOrderItemLotMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                end;

                            Rec."Matrix Recording Type"::"Size Run Horizontal", Rec."Matrix Recording Type"::"Size Run Vertical":
                                begin
                                    if not this.PurchaseOrderMatrixItemSize.GetLocations(Rec, this.TempDate, this.TempLocation, true) then
                                        exit;

                                    this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(Rec, '', '', this.TempPurchaseOrderMatrixEntry);
                                    this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, this.TempPurchMatrixHeader);
                                    CurrPage.PurchOrderItemSizeMatrix.Page.SetPurchMatrixHeaderTable(this.TempPurchMatrixHeader);
                                    this.PurchaseOrderMatrixItemSize.GenerateMatrixLines(Rec, this.TempDate, this.TempLocation, this.TempPurchMatrixLine, this.TempItemVariant);

                                    PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
                                    CurrPage.PurchOrderItemSizeMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                end;
                        end;
                    end;
                }

                action(CopyLocationToLocations)
                {
                    Caption = 'Copy Location to Locations';
                    ToolTip = 'Copies the values from one location line to other location lines.';
                    Image = Copy;
                    Visible = Rec."Distribution Direction" = Rec."Distribution Direction"::"Bottom Up";

                    trigger OnAction()
                    begin
                        PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);

                        case Rec."Matrix Recording Type" of
                            Rec."Matrix Recording Type"::"Item Lot":
                                begin
                                    CurrPage.PurchOrderItemLotMatrix.Page.CopyLocationToLocations();
                                    CurrPage.PurchOrderItemLotMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                end;
                            Rec."Matrix Recording Type"::"Size Run Horizontal", Rec."Matrix Recording Type"::"Size Run Vertical":
                                begin
                                    CurrPage.PurchOrderItemSizeMatrix.Page.CopyLocationToLocations();
                                    CurrPage.PurchOrderItemSizeMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                end;
                        end;
                    end;
                }
            }

            group(Colours)
            {
                Caption = 'Colours';

                action(CopyColourToColours)
                {
                    Caption = 'Copy Colour to Colours';
                    ToolTip = 'Copies the values from one colour line to other colour lines.';
                    Image = CopyDocument;

                    trigger OnAction()
                    begin
                        PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);

                        case Rec."Matrix Recording Type" of
                            Rec."Matrix Recording Type"::"Item Lot":
                                begin
                                    CurrPage.PurchOrderItemLotMatrix.Page.CopyColourToColours();
                                    CurrPage.PurchOrderItemLotMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                end;
                            Rec."Matrix Recording Type"::"Size Run Horizontal", Rec."Matrix Recording Type"::"Size Run Vertical":
                                begin
                                    CurrPage.PurchOrderItemSizeMatrix.Page.CopyColourToColours();
                                    CurrPage.PurchOrderItemSizeMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                end;
                        end;
                    end;
                }
            }

            group(DistributionActions)
            {
                Caption = 'Distribution';

                action(SuggestDistribution)
                {
                    Caption = 'Suggest Distribution';
                    ToolTip = 'Suggests a distribution based on the distribution type.';
                    Image = Suggest;
                    Visible = DistributionVisible;

                    trigger OnAction()
                    begin
                        case Rec."Matrix Recording Type" of
                            Rec."Matrix Recording Type"::"Item Lot":
                                begin
                                    CurrPage.PurchOrderItemLotMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                    CurrPage.PurchOrderItemLotMatrix.Page.Distribute(Enum::"Distribute By Weight Step"::"Suggest Distribution");
                                end;
                            Rec."Matrix Recording Type"::"Size Run Horizontal", Rec."Matrix Recording Type"::"Size Run Vertical":
                                begin
                                    CurrPage.PurchOrderItemSizeMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                    CurrPage.PurchOrderItemSizeMatrix.Page.Distribute(Enum::"Distribute By Weight Step"::"Suggest Distribution");
                                end;
                        end;
                        PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
                    end;
                }

                action(DistributeRemainders)
                {
                    Caption = 'Distribute Remainders';
                    ToolTip = 'Distributes the remainders.';
                    Image = DistributionGroup;
                    Visible = DistributionVisible;

                    trigger OnAction()
                    begin
                        PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
                        case Rec."Matrix Recording Type" of
                            Rec."Matrix Recording Type"::"Item Lot":
                                begin
                                    CurrPage.PurchOrderItemLotMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                    CurrPage.PurchOrderItemLotMatrix.Page.Distribute(Enum::"Distribute By Weight Step"::"Distribute Remainders");
                                end;

                            Rec."Matrix Recording Type"::"Size Run Horizontal", Rec."Matrix Recording Type"::"Size Run Vertical":
                                begin
                                    CurrPage.PurchOrderItemSizeMatrix.Page.SetChangeLog(TempChangeLogEntry);
                                    CurrPage.PurchOrderItemSizeMatrix.Page.Distribute(Enum::"Distribute By Weight Step"::"Distribute Remainders");
                                end;
                        end;
                    end;
                }
            }
        }
        area(Promoted)
        {
            actionref(SaveChanges_Promoted; "Save Changes")
            {
            }

            group(LocationsPromoted)
            {
                Caption = 'Locations';

                actionref(GetShopLocations_Promoted; "Get Locations")
                {
                }

                actionref(GetLocationGroup_Promoted; "Get Location Group")
                {
                }

                actionref(CopyLocationToLocations_Promoted; CopyLocationToLocations)
                {
                }
            }

            group(ColoursPromoted)
            {
                Caption = 'Colours';

                actionref(CopyColourToColours_Promoted; CopyColourToColours)
                {
                }
            }

            group(DistributionActionsPromoted)
            {
                Caption = 'Distribution';

                actionref(SuggestDistribution_Promoted; SuggestDistribution)
                {
                }

                actionref(DistributeRemainders_Promoted; DistributeRemainders)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        Item: Record Item;
    begin
        this.PurchaseOrderMatrixMgt.InitializePurchMatrix(PurchaseLine, Rec, TempPurchMatrixHeader);

        Rec.CalcFields("Buy-from Vendor Name");
        CurrPage.Caption := Format(Rec."Source Type") + ' - ' +
                            Rec."Source No." + ', ' +
                            Rec.FieldCaption("Buy-from Vendor No.") + ': ' +
                            Rec."Buy-from Vendor No." + ' - ' +
                            Rec."Buy-from Vendor Name";

        Item.SetLoadFields("No.", Description);
        if not Item.Get(Rec."Item No.") then
            Clear(Item);

        this.ItemInformation := Item."No." + ' - ' + Item.Description;

        case Rec."Matrix Recording Type" of
            Rec."Matrix Recording Type"::"Item Lot":
                begin
                    this.PurchaseOrderMatrixItemLot.GetItemLots(Rec, this.TempBETFNLotLine);
                    this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, TempPurchMatrixHeader);
                    this.PurchaseOrderMatrixMgt.GetPurchMatrixLines(Rec, this.TempPurchMatrixLine, this.TempLocation, this.TempDate);
                    this.PurchaseOrderMatrixMgt.GetPurchMatrixEntries(Rec, this.TempPurchaseOrderMatrixEntry);
                    CurrPage.PurchOrderItemLotMatrix.Page.SetPurchMatrixHeaderTable(TempPurchMatrixHeader);

                    this.TempPurchMatrixLine.Reset();

                    if this.TempPurchMatrixLine.IsEmpty() then  // build matrix lines initially if no matrix lines exist
                        this.PurchaseOrderMatrixItemLot.GenerateMatrixLines(Rec, this.TempDate, this.TempLocation, this.TempPurchMatrixLine);

                    CurrPage.PurchOrderItemLotMatrix.Page.ShareTables(this.TempPurchMatrixLine, this.TempPurchaseOrderMatrixEntry, this.TempBETFNLotLine, this.TempChangeLogEntry);
                end;
            Rec."Matrix Recording Type"::"Size Run Horizontal", Rec."Matrix Recording Type"::"Size Run Vertical":
                begin
                    this.PurchaseOrderMatrixItemSize.GetItemVariants(Rec, this.TempItemVariant);
                    this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, TempPurchMatrixHeader);
                    this.PurchaseOrderMatrixMgt.GetPurchMatrixLines(Rec, this.TempPurchMatrixLine, this.TempLocation, this.TempDate);
                    this.PurchaseOrderMatrixMgt.GetPurchMatrixEntries(Rec, this.TempPurchaseOrderMatrixEntry);

                    this.TempPurchMatrixLine.Reset();

                    if this.TempPurchMatrixLine.IsEmpty() then  // build matrix lines initially if no matrix lines exist
                        this.PurchaseOrderMatrixItemSize.GenerateMatrixLines(Rec, this.TempDate, this.TempLocation, this.TempPurchMatrixLine, this.TempItemVariant);

                    CurrPage.PurchOrderItemSizeMatrix.Page.ShareTables(this.TempPurchMatrixHeader, this.TempPurchMatrixLine, this.TempPurchaseOrderMatrixEntry, this.TempItemVariant, this.TempChangeLogEntry);
                end;
        end;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        SaveChangesQst: Label 'Do you want to save the changes?';
    begin
        if not this.PurchaseOrderMatrixMgt.CheckChangeLogExist(TempChangeLogEntry) then
            exit(true);

        if not ConfirmManagement.GetResponse(SaveChangesQst, true) then
            exit(true);

        case Rec."Matrix Recording Type" of
            Rec."Matrix Recording Type"::"Item Lot":
                this.PurchaseOrderMatrixItemLot.TakeOverMatrixEntriesIntoPurchaseOrder(Rec, this.TempPurchaseOrderMatrixEntry);

            Rec."Matrix Recording Type"::"Size Run Horizontal",
            Rec."Matrix Recording Type"::"Size Run Vertical":
                this.PurchaseOrderMatrixItemSize.TakeOverMatrixEntriesIntoPurchaseOrder(Rec, this.TempPurchaseOrderMatrixEntry);
        end;

        PurchaseOrderMatrixMgt.CreatePurchMatrixHeaders(Rec, this.TempPurchMatrixHeader);
        PurchaseOrderMatrixMgt.CreatePurchMatrixLines(Rec, this.TempPurchMatrixLine);
        PurchaseOrderMatrixMgt.CreatePurchMatrixEntries(Rec, this.TempPurchaseOrderMatrixEntry);

        exit(true);
    end;

    trigger OnClosePage()
    begin
        this.PurchaseOrderMatrixMgt.DeletePurchaseOrderMatrixRecordingLock(Enum::"Purch Matrix Source Type"::"Purchase Matrix Header", Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        this.PurchaseOrderMatrixMgt.GetTempPurchMatrixHeaderData(Rec, TempPurchMatrixHeader);
        this.DistributionVisible := Rec."Distribution Direction" = Rec."Distribution Direction"::"Top Down";
        this.DefaultLotFactboxVisible := Rec."Matrix Recording Type" in [Rec."Matrix Recording Type"::"Size Run Horizontal", Rec."Matrix Recording Type"::"Size Run Vertical"];

        if this.DefaultLotFactboxVisible then
            this.SetDefaultLotFactboxFilter();

        if Rec."Matrix Recording Type" = Rec."Matrix Recording Type"::"Item Lot" then
            CurrPage.PurchOrderItemLotMatrix.Page.SetPurchMatrixHeaderTable(TempPurchMatrixHeader)
        else
            CurrPage.PurchOrderItemSizeMatrix.Page.SetPurchMatrixHeaderTable(TempPurchMatrixHeader);
    end;

    internal procedure SetPurchaseLine(PurchaseLine2: Record "Purchase Line")
    begin
        PurchaseLine2.TestField("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine2.TestField("Document No.");
        PurchaseLine2.TestField(Type, PurchaseLine.Type::Item);
        PurchaseLine2.TestField("No.");

        PurchaseLine := PurchaseLine2;
    end;

    local procedure SaveDistributionData(var PurchMatrixHeader: Record "Purch Matrix Header")
    begin
        PurchMatrixHeader.Modify(false);
        PurchaseOrderMatrixMgt.WriteChangelog(TempChangeLogEntry);
        case Rec."Matrix Recording Type" of
            Rec."Matrix Recording Type"::"Item Lot":
                begin
                    this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(Rec, '', Rec.Colour, this.TempPurchaseOrderMatrixEntry);
                    CurrPage.PurchOrderItemLotMatrix.Page.SetChangeLog(TempChangeLogEntry);
                end;
            Rec."Matrix Recording Type"::"Size Run Horizontal",
            Rec."Matrix Recording Type"::"Size Run Vertical":
                begin
                    this.PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(Rec, '', Rec.Colour, this.TempPurchaseOrderMatrixEntry);
                    CurrPage.PurchOrderItemSizeMatrix.Page.SetChangeLog(TempChangeLogEntry);
                end;
        end;

    end;

    local procedure SetDefaultLotFactboxFilter()
    var
        DefaultLotHeader: Record "Default Lot Header";
        PurchMatrixLine: Record "Purch Matrix Line";
    begin
        CurrPage.PurchOrderItemSizeMatrix.Page.GetRecord(PurchMatrixLine);
        this.PurchaseOrderMatrixItemSize.GetDefaultLotFactBoxFilter(Rec, PurchMatrixLine, this.TempItemVariant, DefaultLotHeader);
        CurrPage.DefaultLotFactbox.Page.SetTableView(DefaultLotHeader);
    end;


    protected var
        TempPurchMatrixHeader: Record "Purch Matrix Header" temporary;
        TempPurchMatrixLine: Record "Purch Matrix Line" temporary;
        TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary;
        TempBETFNLotLine: Record "BET FN Lot Line" temporary;
        TempItemVariant: Record "Item Variant" temporary;
        TempLocation: Record Location temporary;
        TempDate: Record Date temporary;
        TempChangeLogEntry: Record "Change Log Entry" temporary;
        PurchaseLine: Record "Purchase Line";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        PurchaseOrderMatrixItemLot: Codeunit "Purch Order Matrix Item Lot";
        PurchaseOrderMatrixItemSize: Codeunit "Purch Order Matrix Item Size";
        ItemInformation: Text;
        DistributionVisible: Boolean;
        DefaultLotFactboxVisible: Boolean;
}

