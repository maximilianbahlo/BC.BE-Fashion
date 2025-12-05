/// <summary>
/// [item-journal]
/// Modules: 
/// </summary>
page 5079404 "BET FN Item Journal Sale"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Fashion Item Journals';
    DataCaptionFields = "Journal Batch Name";
    DelayedInsert = true;
    PageType = Worksheet;
    SaveValues = true;
    SourceTable = "Item Journal Line";
    UsageCategory = None;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#47125 Pending removal - Use standard page Item Journal (40, Worksheet) (will be removed on version 30.0)';
    ObsoleteTag = '27.1';

    layout
    {
        area(Content)
        {
            field("Current Jnl. Batch Name"; this.CurrentJnlBatchName)
            {
                ToolTip = 'Specifies the Journal Batch Name.';
                Caption = 'Batch Name';
                Lookup = true;

                trigger OnLookup(var Text: Text): Boolean
                begin
                    CurrPage.SaveRecord();
                    this.ItemJnlManagement.LookupName(this.CurrentJnlBatchName, Rec);
                    CurrPage.Update(false);
                end;

                trigger OnValidate()
                begin
                    this.ItemJnlManagement.CheckName(this.CurrentJnlBatchName, Rec);
                    this.CurrentJnlBatchNameGOnAfterVal();
                end;
            }
            repeater(Control5079251)
            {
                ShowCaption = false;
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                    Visible = false;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ToolTip = 'Specifies the Entry Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';

                    trigger OnValidate()
                    begin
                        this.ItemJnlManagement.GetItem(Rec."Item No.", this.ItemDescription);
                        Rec.ShowShortcutDimCode(this.ShortcutDimCode);
                    end;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                }
                field(Size; Rec."BET FN Size")
                {
                }
                field("EAN-Code"; Rec."BET FN EAN Code")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
                {
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Visible = true;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the Unit of Measure Code.';
                }
                field("Unit Amount"; Rec."Unit Amount")
                {
                    ToolTip = 'Specifies the Unit Amount.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ToolTip = 'Specifies the Unit Cost.';
                }
                field("Gross Sales Price (LCY)"; Rec."BET FN Gross Sales Price LCY")
                {
                }
                field("Label Price (LCY)"; Rec."BET FN Label Price LCY")
                {
                }
                field("Indirect Cost %"; Rec."Indirect Cost %")
                {
                    ToolTip = 'Specifies the Indirect Cost %.';
                    Visible = false;
                }
                field("Cash Register No."; Rec."BET FN Cash Register No")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
                    ObsoleteTag = '26.4';
                    Visible = false;
                }
                field("Sale Time"; Rec."BET FN Sale Time")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39684 Pending removal - not used anymore (29.0)';
                    ObsoleteTag = '26.4';
                    Visible = false;
                }
                field("Salespers./Purch. Code"; Rec."Salespers./Purch. Code")
                {
                    ToolTip = 'Specifies the Salesperson Code or the Purchaser Code.';
                    Visible = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ToolTip = 'Specifies the External Document No.';
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No.';
                }
                field("Ident Numbers Type"; Rec."BET FN Identification Nos Type")
                {
                }
                field("Realized Gross Sales Price (L."; Rec."BET FN Real Gs Sales Pr LCY")
                {
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the Shortcut Dimension 1 Code.';
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the Shortcut Dimension 2 Code.';
                    Visible = false;
                }
                field("ShortcutDimCode_G[3]"; this.ShortcutDimCode[3])
                {
                    ToolTip = 'Specifies the Shortcut Dimension Code 3.';
                    CaptionClass = '1,2,3';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(3, this.ShortcutDimCode[3]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(3, this.ShortcutDimCode[3]);
                    end;
                }
                field("ShortcutDimCode_G[4]"; this.ShortcutDimCode[4])
                {
                    ToolTip = 'Specifies the Shortcut Dimension Code 4.';
                    CaptionClass = '1,2,4';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(4, this.ShortcutDimCode[4]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(4, this.ShortcutDimCode[4]);
                    end;
                }
                field("ShortcutDimCode_G[5]"; this.ShortcutDimCode[5])
                {
                    ToolTip = 'Specifies the Shortcut Dimension Code 5.';
                    CaptionClass = '1,2,5';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(5, this.ShortcutDimCode[5]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(5, this.ShortcutDimCode[5]);
                    end;
                }
                field("ShortcutDimCode_G[6]"; this.ShortcutDimCode[6])
                {
                    ToolTip = 'Specifies the Shortcut Dimension Code 6.';
                    CaptionClass = '1,2,6';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(6, this.ShortcutDimCode[6]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(6, this.ShortcutDimCode[6]);
                    end;
                }
                field("ShortcutDimCode_G[7]"; this.ShortcutDimCode[7])
                {
                    ToolTip = 'Specifies the Shortcut Dimension Code 7.';
                    CaptionClass = '1,2,7';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(7, this.ShortcutDimCode[7]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(7, this.ShortcutDimCode[7]);
                    end;
                }
                field("ShortcutDimCode_G[8]"; this.ShortcutDimCode[8])
                {
                    ToolTip = 'Specifies the Shortcut Dimension Code 8.';
                    CaptionClass = '1,2,8';
                    Visible = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec.LookupShortcutDimCode(8, this.ShortcutDimCode[8]);
                    end;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(8, this.ShortcutDimCode[8]);
                    end;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ToolTip = 'Specifies the General Business Posting Group.';
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ToolTip = 'Specifies the General Product Posting Group.';
                    Visible = false;
                }
                field("Applies-to Entry"; Rec."Applies-to Entry")
                {
                    ToolTip = 'Specifies the Applies-to Entry.';
                }
                field("Applies-from Entry"; Rec."Applies-from Entry")
                {
                    ToolTip = 'Specifies the Applies-from Entry.';
                    Visible = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ToolTip = 'Specifies the Transaction Type.';
                    Visible = false;
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ToolTip = 'Specifies the Transport Method.';
                    Visible = false;
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ToolTip = 'Specifies the Country/Region Code.';
                    Visible = false;
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ToolTip = 'Specifies the Reason Code.';
                    Visible = false;
                }
            }
            group(Control5079204)
            {
                ShowCaption = false;
                field("Item Description"; this.ItemDescription)
                {
                    ToolTip = 'Specifies the Item Description.';
                    Caption = 'Item Description';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            group("&Line")
            {
                Caption = 'Line';
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    ToolTip = 'Dimensions';
                    Image = Dimensions;
                    ShortcutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions();
                        CurrPage.SaveRecord();
                    end;
                }
                action("Item &Tracking Lines")
                {
                    Caption = 'Item Tracking Lines';
                    ToolTip = 'Item Tracking Lines';
                    Image = ItemTrackingLines;

                    trigger OnAction()
                    begin
                        Rec.OpenItemTrackingLines(false);
                    end;
                }
            }
            group("&Item")
            {
                Caption = 'Item';
                action(Card)
                {
                    Caption = 'Card';
                    ToolTip = 'Card';
                    Image = EditLines;
                    RunObject = page "Item Card";
                    RunPageLink = "No." = field("Item No.");
                    ShortcutKey = 'Shift+F7';
                }
                action("Ledger E&ntries")
                {
                    Caption = 'Ledger Entries';
                    ToolTip = 'Ledger Entries';
                    Image = LedgerEntries;
                    RunObject = page "Item Ledger Entries";
                    RunPageLink = "Item No." = field("Item No.");
                    RunPageView = sorting("Item No.");
                    ShortcutKey = 'Ctrl+F7';
                }
                group("Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = Timeline;
                    action("Event")
                    {
                        Caption = 'Event';
                        ToolTip = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            this.ItemAvailabilityFormsMgt.ShowItemAvailabilityFromItemJnlLine(Rec, "Item Availability Type"::"Event");
                        end;
                    }
                    action(Period)
                    {
                        Caption = 'Period';
                        ToolTip = 'Period';
                        Image = Period;

                        trigger OnAction()
                        begin
                            this.ItemAvailabilityFormsMgt.ShowItemAvailabilityFromItemJnlLine(Rec, "Item Availability Type"::Period);
                        end;
                    }
                    action("Variant")
                    {
                        Caption = 'Variant';
                        ToolTip = 'Variant';
                        Image = ItemVariant;

                        trigger OnAction()
                        begin
                            this.ItemAvailabilityFormsMgt.ShowItemAvailabilityFromItemJnlLine(Rec, "Item Availability Type"::Variant);
                        end;
                    }
                    action(Location)
                    {
                        Caption = 'Location Code';
                        ToolTip = 'Location';
                        Image = Warehouse;

                        trigger OnAction()
                        begin
                            this.ItemAvailabilityFormsMgt.ShowItemAvailabilityFromItemJnlLine(Rec, "Item Availability Type"::Location);
                        end;
                    }
                    action("BOM Level")
                    {
                        Caption = 'BOM Level';
                        ToolTip = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            this.ItemAvailabilityFormsMgt.ShowItemAvailabilityFromItemJnlLine(Rec, "Item Availability Type"::BOM);
                        end;
                    }
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("E&xplode BOM")
                {
                    Caption = 'Explode BOM';
                    ToolTip = 'Explode BOM';
                    Image = ExplodeBOM;
                    RunObject = codeunit "Item Jnl.-Explode BOM";
                }
                action("&Calculate Whse. Adjustment")
                {
                    Caption = 'Calculate Whse. Adjustment';
                    ToolTip = 'Calculate Whse. Adjustment';
                    Image = CalculateWarehouseAdjustment;
                    Ellipsis = true;

                    trigger OnAction()
                    begin
                        this.CalculateWhseAdjustment.SetItemJnlLine(Rec);
                        this.CalculateWhseAdjustment.RunModal();
                        Clear(this.CalculateWhseAdjustment);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'Posting';
                action("Test Report")
                {
                    Caption = 'Test Report';
                    ToolTip = 'Test Report';
                    Ellipsis = true;
                    Image = TestReport;

                    trigger OnAction()
                    begin
                        this.TestReportPrint.PrintItemJnlLine(Rec);
                    end;
                }
                action("P&ost")
                {
                    Caption = 'Post';
                    ToolTip = 'Post';
                    Image = Post;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Item Jnl.-Post", Rec);
                        this.CurrentJnlBatchName := Rec.GetRangeMax("Journal Batch Name");
                        CurrPage.Update(false);
                    end;
                }
                action("Post and &Print")
                {
                    Caption = 'Post and Print';
                    ToolTip = 'Post and Print';
                    Image = PostPrint;
                    ShortcutKey = 'Shift+F9';

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"Item Jnl.-Post+Print", Rec);
                        this.CurrentJnlBatchName := Rec.GetRangeMax("Journal Batch Name");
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
        this.ItemJnlManagement.GetItem(Rec."Item No.", this.ItemDescription);
    end;

    trigger OnAfterGetRecord()
    begin
        Rec.ShowShortcutDimCode(this.ShortcutDimCode);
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
        Clear(this.ShortcutDimCode);
    end;

    trigger OnOpenPage()
    var
        JnlSelected: Boolean;
    begin
        this.ItemJnlManagement.TemplateSelection(Page::"Item Journal", 0, false, Rec, JnlSelected);
        if not JnlSelected then
            Error('');
        this.ItemJnlManagement.OpenJnl(this.CurrentJnlBatchName, Rec);
    end;

    var
        CalculateWhseAdjustment: Report "Calculate Whse. Adjustment";
        ItemAvailabilityFormsMgt: Codeunit "Item Availability Forms Mgt";
        ItemJnlManagement: Codeunit ItemJnlManagement;
        TestReportPrint: Codeunit "Test Report-Print";
        CurrentJnlBatchName: Code[10];
        ShortcutDimCode: array[8] of Code[20];
        ItemDescription: Text[100];

    local procedure CurrentJnlBatchNameGOnAfterVal()
    begin
        CurrPage.SaveRecord();
        this.ItemJnlManagement.SetName(this.CurrentJnlBatchName, Rec);
        CurrPage.Update(false);
    end;
}

