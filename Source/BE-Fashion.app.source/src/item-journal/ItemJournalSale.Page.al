page 5079404 "Item Journal Sale"
{
    // BEDAV HW 08.09.16 ItemNoOnAfterInput, Aufruf Funktion CU240 - ItemJnlMgt_GC.OnAfterInputItemNo(Text); auskommentiert, da nicht vorhanden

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
                field("Posting Date"; "Posting Date")
                {
                }
                field("Document Date"; "Document Date")
                {
                    Visible = false;
                }
                field("Entry Type"; "Entry Type")
                {
                    OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.';
                }
                field("Document No."; "Document No.")
                {
                }
                field("Location Code"; "Location Code")
                {
                    Visible = true;
                }
                field("Cash Register No."; "Cash Register No.")
                {
                }
                field("Sale Time"; "Sale Time")
                {
                }
                field("Salespers./Purch. Code"; "Salespers./Purch. Code")
                {
                    Visible = false;
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("External Document No."; "External Document No.")
                {
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Lot No."; "Lot No.")
                {
                }
                field("EAN-Code"; "EAN-Code")
                {
                }
                field("Item No."; "Item No.")
                {

                    trigger OnValidate()
                    begin
                        ItemJnlMgt_GC.GetItem("Item No.", ItemDescription_G);
                        ShowShortcutDimCode(ShortcutDimCode_G);
                    end;
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Unit Amount"; "Unit Amount")
                {
                }
                field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
                {
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                }
                field("Realized Gross Sales Price (L."; "Realized Gross Sales Price (L.")
                {
                }
                field(Description; Description)
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("ShortcutDimCode_G[3]"; ShortcutDimCode_G[3])
                {
                    CaptionClass = '1,2,3';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(3, ShortcutDimCode_G[3]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(3, ShortcutDimCode_G[3]);
                    end;
                }
                field("ShortcutDimCode_G[4]"; ShortcutDimCode_G[4])
                {
                    CaptionClass = '1,2,4';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(4, ShortcutDimCode_G[4]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(4, ShortcutDimCode_G[4]);
                    end;
                }
                field("ShortcutDimCode_G[5]"; ShortcutDimCode_G[5])
                {
                    CaptionClass = '1,2,5';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(5, ShortcutDimCode_G[5]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(5, ShortcutDimCode_G[5]);
                    end;
                }
                field("ShortcutDimCode_G[6]"; ShortcutDimCode_G[6])
                {
                    CaptionClass = '1,2,6';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(6, ShortcutDimCode_G[6]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(6, ShortcutDimCode_G[6]);
                    end;
                }
                field("ShortcutDimCode_G[7]"; ShortcutDimCode_G[7])
                {
                    CaptionClass = '1,2,7';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(7, ShortcutDimCode_G[7]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(7, ShortcutDimCode_G[7]);
                    end;
                }
                field("ShortcutDimCode_G[8]"; ShortcutDimCode_G[8])
                {
                    CaptionClass = '1,2,8';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupShortcutDimCode(8, ShortcutDimCode_G[8]);
                    end;

                    trigger OnValidate()
                    begin
                        ValidateShortcutDimCode(8, ShortcutDimCode_G[8]);
                    end;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Indirect Cost %"; "Indirect Cost %")
                {
                    Visible = false;
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Applies-to Entry"; "Applies-to Entry")
                {
                }
                field("Applies-from Entry"; "Applies-from Entry")
                {
                    Visible = false;
                }
                field("Transaction Type"; "Transaction Type")
                {
                    Visible = false;
                }
                field("Transport Method"; "Transport Method")
                {
                    Visible = false;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                    Visible = false;
                }
                field("Reason Code"; "Reason Code")
                {
                    Visible = false;
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
                field("Item Description"; ItemDescription_G)
                {
                    Caption = 'Item Description';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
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
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        ShowDimensions();
                        CurrPage.SaveRecord();
                    end;
                }
                action("Item &Tracking Lines")
                {
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;

                    trigger OnAction()
                    begin
                        OpenItemTrackingLines(false);
                    end;
                }
            }
            group("&Item")
            {
                Caption = '&Item';
                action(Card)
                {
                    Caption = 'Card';
                    Image = EditLines;
                    RunObject = Page "Item Card";
                    RunPageLink = "No." = FIELD("Item No.");
                    ShortCutKey = 'Shift+F7';
                }
                action("Ledger E&ntries")
                {
                    Caption = 'Ledger E&ntries';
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
                        Caption = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByEvent())
                        end;
                    }
                    action(Period)
                    {
                        Caption = 'Period';
                        Image = Period;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByPeriod())
                        end;
                    }
                    action(Variant)
                    {
                        Caption = 'Variant';
                        Image = ItemVariant;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByVariant())
                        end;
                    }
                    action(Location)
                    {
                        Caption = 'Location';
                        Image = Warehouse;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt_GC.ShowItemAvailFromItemJnlLine(Rec, ItemAvailFormsMgt_GC.ByLocation())
                        end;
                    }
                    action("BOM Level")
                    {
                        Caption = 'BOM Level';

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
                    Caption = 'E&xplode BOM';
                    Image = ExplodeBOM;
                    RunObject = Codeunit "Item Jnl.-Explode BOM";
                }
                action("&Calculate Whse. Adjustment")
                {
                    Caption = '&Calculate Whse. Adjustment';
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
                    Caption = 'Test Report';
                    Ellipsis = true;
                    Image = TestReport;

                    trigger OnAction()
                    begin
                        ReportPrint_GC.PrintItemJnlLine(Rec);
                    end;
                }
                action("P&ost")
                {
                    Caption = 'P&ost';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Item Jnl.-Post", Rec);
                        CurrentJnlBatchName_G := GetRangeMax("Journal Batch Name");
                        CurrPage.Update(false);
                    end;
                }
                action("Post and &Print")
                {
                    Caption = 'Post and &Print';
                    Image = PostPrint;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Shift+F9';

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Item Jnl.-Post+Print", Rec);
                        CurrentJnlBatchName_G := GetRangeMax("Journal Batch Name");
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        ItemJnlMgt_GC.GetItem("Item No.", ItemDescription_G);
    end;

    trigger OnAfterGetRecord()
    begin
        ShowShortcutDimCode(ShortcutDimCode_G);
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        ItemTypeForbiddenErr: Label 'You cannot use entry type %1 in this journal.', Comment = '%1';
    begin
        if "Entry Type" > "Entry Type"::"Negative Adjmt." then
            Error(ItemTypeForbiddenErr, "Entry Type");
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SetUpNewLine(xRec);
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

    local procedure ItemNoOnAfterInput(var Text: Text[1024])
    begin
        //BEDAV HW 08.09.16 ItemJnlMgt_GC.OnAfterInputItemNo(Text);
    end;
}

