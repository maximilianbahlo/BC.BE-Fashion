/// <summary>
/// [stock-value]
/// Modules: 
/// </summary>
page 5232589 "BET FN Stock Value Entries"
{
    // BEDAV USC 15.11.12
    // BEDAV USC 03.06.13 Feld Document No. und Funktion Navigate
    // BEADV TK 21.06.13 Feld Reduction Qty.
    // BEDAV SF 22.04.15 Felder ein/ausblenden

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stock Value Entries';
    DataCaptionExpression = GetCaption();
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Stock Value Entry";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Item Ledger Entry Type"; Rec."Item Ledger Entry Type")
                {
                    ToolTip = 'Specifies the Item Ledger Entry Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Equation Location Code"; Rec."Equation Location Code")
                {
                    ToolTip = 'Specifies the Equation Location Code.';
                    Visible = false;
                }
                field("Valued Quantity"; Rec."Valued Quantity")
                {
                    ToolTip = 'Specifies the Valued Quantity.';
                }
                field("Valuation Price"; Rec."Valuation Price")
                {
                    ToolTip = 'Specifies the Valuation Price.';
                }
                field("Sales Stock Value"; Rec."Sales Stock Value")
                {
                    ToolTip = 'Specifies the Sales Stock Value.';
                }
                field("Reduction Quantity"; Rec."Reduction Quantity")
                {
                    ToolTip = 'Specifies the Reduction Quantity.';
                    DecimalPlaces = 0 : 5;
                }
                field("Reduction (Expected)"; Rec."Reduction (Expected)")
                {
                    ToolTip = 'Specifies the expected Reduction.';
                }
                field("Reduction (Actual)"; Rec."Reduction (Actual)")
                {
                    ToolTip = 'Specifies the actual Reduction.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Stock Value Entry Type"; Rec."Stock Value Entry Type")
                {
                    ToolTip = 'Specifies the Stock Value Entry Type.';
                }
                field(Expected; Rec.Expected)
                {
                    ToolTip = 'Specifies if the entry is expected.';
                }
                field(Positive; Rec.Positive)
                {
                    ToolTip = 'Specifies if the entry is positive.';
                }
                field(Adjustment; Rec.Adjustment)
                {
                    ToolTip = 'Specifies if the entry is an adjustment.';
                }
                field(PriceCorrection; Rec."Price Correction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if entry have price correction.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079218; Links)
            {
                Visible = false;
            }
            systempart(Control5079217; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Navigate")
            {
                Caption = 'Navigate';
                ToolTip = 'Navigate';
                Image = Navigate;

                trigger OnAction()
                var
                    Navigate_LP: Page Navigate;
                begin
                    Navigate_LP.SetDoc(Rec."Posting Date", Rec."Document No.");
                    Navigate_LP.Run();
                end;
            }
            group("Ent&ry")
            {
                Caption = 'Entry';
                Image = Entry;
                action("&Item Ledger Entries")
                {
                    Caption = 'Item Ledger Entries';
                    ToolTip = 'Item Ledger Entries';
                    Image = ItemLedger;
                    RunObject = page "Item Ledger Entries";
                    RunPageLink = "Entry No." = field("Item Ledger Entry No.");
                    ShortcutKey = 'Ctrl+F7';
                }
                action("&Value Entries")
                {
                    Caption = 'Value Entries';
                    ToolTip = 'Value Entries';
                    Image = ValueLedger;
                    RunObject = page "Value Entries";
                    RunPageLink = "Item Ledger Entry No." = field("Item Ledger Entry No.");
                    RunPageView = sorting("Item Ledger Entry No.");
                    ShortcutKey = 'Ctrl+F7';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Navigate_Promoted"; "&Navigate")
                {
                }
            }
        }
    }

    procedure GetCaption(): Text[250]
    var
        Item_LT: Record Item;
        Location_LT: Record Location;
        ObjTransl_LT: Record "Object Translation";
        Description_L: Text[100];
        SourceTableName_L: Text[100];
        SourceFilter_L: Text;
    begin
        Description_L := '';

        case true of
            Rec.GetFilter("Item Ledger Entry No.") <> '':
                begin
                    SourceTableName_L := CopyStr(ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 32), 1, 100);
                    SourceFilter_L := Rec.GetFilter("Item Ledger Entry No.");
                end;
            Rec.GetFilter("Item No.") <> '':
                begin
                    SourceTableName_L := CopyStr(ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 27), 1, 100);
                    SourceFilter_L := Rec.GetFilter("Item No.");
                    if MaxStrLen(Item_LT."No.") >= StrLen(SourceFilter_L) then
                        if Item_LT.Get(SourceFilter_L) then
                            Description_L := Item_LT.Description;
                end;
            Rec.GetFilter("Location Code") <> '':
                begin
                    SourceTableName_L := copystr(ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 14), 1, 100);
                    SourceFilter_L := Rec.GetFilter("Location Code");
                    if MaxStrLen(Location_LT.Code) >= StrLen(SourceFilter_L) then
                        if Location_LT.Get(SourceFilter_L) then
                            Description_L := Location_LT.Name;
                end;
        end;

        exit(CopyStr(StrSubstNo('%1 %2 %3', SourceTableName_L, SourceFilter_L, Description_L), 1, 250));
    end;
}

