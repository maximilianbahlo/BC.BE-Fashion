/// <summary>
/// [item-journal]
/// Modules: 
/// </summary>
page 5079404 "BET FN Item Journal Sale"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Item Journal';
    DataCaptionFields = "Journal Batch Name";
    DelayedInsert = true;
    PageType = Worksheet;
    SaveValues = true;
    SourceTable = "Item Journal Line";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            field("Current Jnl. Batch Name"; CurrentJnlBatchName_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Journal Batch Name.';
                Caption = 'Batch Name';
                Lookup = true;

                trigger OnLookup(var Text: Text): Boolean
                begin
                    CurrPage.SaveRecord();
                    ItemJnlMgt_GC.LookupName(CurrentJnlBatchName_G, Rec);
                    CurrPage.Update(false);
                end;

                trigger OnValidate()
                begin
                    ItemJnlMgt_GC.CheckName(CurrentJnlBatchName_G, Rec);
                    CurrentJnlBatchNameGOnAfterVal();
                end;
            }
            repeater(Control5079251)
            {
                ShowCaption = false;
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                    Visible = false;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Visible = true;
                }
                field("Cash Register No."; Rec."BET FN Cash Register No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cash Register No.';
                }
                field("Sale Time"; Rec."BET FN Sale Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sale Time.';
                }
                field("Salespers./Purch. Code"; Rec."Salespers./Purch. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesperson Code or the Purchaser Code.';
                    Visible = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the External Document No.';
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot No.';
                }
                field("EAN-Code"; Rec."BET FN EAN Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';

                    trigger OnValidate()
                    begin
                        ItemJnlMgt_GC.GetItem(Rec."Item No.", ItemDescription_G);
                        Rec.ShowShortcutDimCode(ShortcutDimCode_G);
                    end;
                }
                field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Unit Amount"; Rec."Unit Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount.';
                }
                field("Gross Sales Price (LCY)"; Rec."BET FN Gross Sales Price LCY")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price (LCY).';
                }
                field("Label Price (LCY)"; Rec."BET FN Label Price LCY")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Price (LCY).';
                }
                field("Realized Gross Sales Price (L."; Rec."BET FN Real Gs Sales Pr LCY")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Price (LCY).';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 1 Code.';
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 2 Code.';
                    Visible = false;
                }
                field("ShortcutDimCode_G[3]"; ShortcutDimCode_G[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension Code 3.';
                    CaptionClass = '1,2,3';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(3, ShortcutDimCode_G[3]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(3, ShortcutDimCode_G[3]);
                    end;
                }
                field("ShortcutDimCode_G[4]"; ShortcutDimCode_G[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension Code 4.';
                    CaptionClass = '1,2,4';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(4, ShortcutDimCode_G[4]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(4, ShortcutDimCode_G[4]);
                    end;
                }
                field("ShortcutDimCode_G[5]"; ShortcutDimCode_G[5])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension Code 5.';
                    CaptionClass = '1,2,5';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(5, ShortcutDimCode_G[5]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(5, ShortcutDimCode_G[5]);
                    end;
                }
                field("ShortcutDimCode_G[6]"; ShortcutDimCode_G[6])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension Code 6.';
                    CaptionClass = '1,2,6';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(6, ShortcutDimCode_G[6]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(6, ShortcutDimCode_G[6]);
                    end;
                }
                field("ShortcutDimCode_G[7]"; ShortcutDimCode_G[7])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension Code 7.';
                    CaptionClass = '1,2,7';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(7, ShortcutDimCode_G[7]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(7, ShortcutDimCode_G[7]);
                    end;
                }
                field("ShortcutDimCode_G[8]"; ShortcutDimCode_G[8])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension Code 8.';
                    CaptionClass = '1,2,8';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(8, ShortcutDimCode_G[8]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(8, ShortcutDimCode_G[8]);
                    end;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Product Posting Group.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Indirect Cost %"; Rec."Indirect Cost %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Indirect Cost %.';
                    Visible = false;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                }
                field("Applies-to Entry"; Rec."Applies-to Entry")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies-to Entry.';
                }
                field("Applies-from Entry"; Rec."Applies-from Entry")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies-from Entry.';
                    Visible = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transaction Type.';
                    Visible = false;
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                    Visible = false;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                    Visible = false;
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                    Visible = false;
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
                field("Item Description"; ItemDescription_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Caption = 'Item Description';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                action(Dimensions)
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    Tooltip = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions();
                        CurrPage.SaveRecord();
                    end;
                }
                action("Item &Tracking Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Item &Tracking Lines';
                    Tooltip = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;

                    trigger OnAction()
                    begin
                        Rec.OpenItemTrackingLines(false);
                    end;
                }
            }
            group("&Item")
            {
                Caption = '&Item';
                action(Card)
                {
                    ApplicationArea = All;
                    Caption = 'Card';
                    Tooltip = 'Card';
                    Image = EditLines;
                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("Item No.");
                    ShortCutKey = 'Shift+F7';
                }
                action("Ledger E&ntries")
                {
                    ApplicationArea = All;
                    Caption = 'Ledger E&ntries';
                    Tooltip = 'Ledger E&ntries';
                    Image = LedgerEntries;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Item No." = FIELD("Item No.");
                    RunPageView = SORTING("Item No.");
                    ShortCutKey = 'Ctrl+F7';
                }
                group("Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = Timeline;
                    action("Event")
                    {
                        ApplicationArea = All;
                        Caption = 'Event';
                        Tooltip = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByEvent())
                        end;
                    }
                    action(Period)
                    {
                        ApplicationArea = All;
                        Caption = 'Period';
                        Tooltip = 'Period';
                        Image = Period;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByPeriod())
                        end;
                    }
                    action(Variant)
                    {
                        ApplicationArea = All;
                        Caption = 'Variant';
                        Tooltip = 'Variant';
                        Image = ItemVariant;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByVariant())
                        end;
                    }
                    action(Location)
                    {
                        ApplicationArea = All;
                        Caption = 'Location Code';
                        Tooltip = 'Location';
                        Image = Warehouse;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByLocation())
                        end;
                    }
                    action("BOM Level")
                    {
                        ApplicationArea = All;
                        Caption = 'BOM Level';
                        Tooltip = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByBOM())
                        end;
                    }
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("E&xplode BOM")
                {
                    ApplicationArea = All;
                    Caption = 'E&xplode BOM';
                    Tooltip = 'E&xplode BOM';
                    Image = ExplodeBOM;
                    RunObject = Codeunit "Item Jnl.-Explode BOM";
                }
                action("&Calculate Whse. Adjustment")
                {
                    ApplicationArea = All;
                    Caption = '&Calculate Whse. Adjustment';
                    Tooltip = '&Calculate Whse. Adjustment';
                    Image = CalculateWarehouseAdjustment;
                    Ellipsis = true;

                    trigger OnAction()
                    begin
                        CalcWhseAdjmt_GR.SetItemJnlLine(Rec);
                        CalcWhseAdjmt_GR.RunModal();
                        Clear(CalcWhseAdjmt_GR);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'P&osting';
                action("Test Report")
                {
                    ApplicationArea = All;
                    Caption = 'Test Report';
                    Tooltip = 'Test Report';
                    Ellipsis = true;
                    Image = TestReport;

                    trigger OnAction()
                    begin
                        ReportPrint_GC.PrintItemJnlLine(Rec);
                    end;
                }
                action("P&ost")
                {
                    ApplicationArea = All;
                    Caption = 'P&ost';
                    Tooltip = 'P&ost';
                    Image = Post;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Item Jnl.-Post", Rec);
                        CurrentJnlBatchName_G := Rec.GetRangeMax("Journal Batch Name");
                        CurrPage.Update(false);
                    end;
                }
                action("Post and &Print")
                {
                    ApplicationArea = All;
                    Caption = 'Post and &Print';
                    Tooltip = 'Post and &Print';
                    Image = PostPrint;
                    ShortCutKey = 'Shift+F9';

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Item Jnl.-Post+Print", Rec);
                        CurrentJnlBatchName_G := Rec.GetRangeMax("Journal Batch Name");
                        CurrPage.Update(false);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("P&ost_Promoted"; "P&ost")
                {
                }
                actionref("Post and &Print_Promoted"; "Post and &Print")
                {
                }
                actionref(Dimensions_Promoted; Dimensions)
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ItemJnlMgt_GC.GetItem(Rec."Item No.", ItemDescription_G);
    end;

    trigger OnAfterGetRecord()
    begin
        Rec.ShowShortcutDimCode(ShortcutDimCode_G);
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        ItemTypeForbiddenErr: Label 'You cannot use entry type %1 in this journal.', Comment = '%1';
    begin
        if Rec."Entry Type".AsInteger() > Rec."Entry Type"::"Negative Adjmt.".AsInteger() then
            Error(ItemTypeForbiddenErr, Rec."Entry Type");
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetUpNewLine(xRec);
        Clear(ShortcutDimCode_G);
    end;

    trigger OnOpenPage()
    var
        JnlSelected_L: Boolean;
    begin
        ItemJnlMgt_GC.TemplateSelection(Page::"Item Journal", 0, false, Rec, JnlSelected_L);
        if not JnlSelected_L then
            Error('');
        ItemJnlMgt_GC.OpenJnl(CurrentJnlBatchName_G, Rec);
    end;

    var
        CalcWhseAdjmt_GR: Report "Calculate Whse. Adjustment";
        ItemJnlMgt_GC: Codeunit ItemJnlManagement;
        ReportPrint_GC: Codeunit "Test Report-Print";
        ItemAvailFormsMgt_GC: Codeunit "Item Availability Forms Mgt";
        CurrentJnlBatchName_G: Code[10];
        ShortcutDimCode_G: array[8] of Code[20];
        ItemDescription_G: Text[50];

    local procedure CurrentJnlBatchNameGOnAfterVal()
    begin
        CurrPage.SaveRecord();
        ItemJnlMgt_GC.SetName(CurrentJnlBatchName_G, Rec);
        CurrPage.Update(false);
    end;
}

