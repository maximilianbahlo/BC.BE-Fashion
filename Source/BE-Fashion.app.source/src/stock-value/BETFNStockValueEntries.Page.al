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
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Item Ledger Entry Type"; Rec."Item Ledger Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Code.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Equation Location Code"; Rec."Equation Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Equation Location Code.';
                    Visible = false;
                }
                field("Valued Quantity"; Rec."Valued Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valued Quantity.';
                }
                field("Valuation Price"; Rec."Valuation Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuation Price.';
                }
                field("Sales Stock Value"; Rec."Sales Stock Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Stock Value.';
                }
                field("Reduction Quantity"; Rec."Reduction Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Quantity.';
                    DecimalPlaces = 0 : 5;
                }
                field("Reduction (Expected)"; Rec."Reduction (Expected)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the expected Reduction.';
                }
                field("Reduction (Actual)"; Rec."Reduction (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the actual Reduction.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Stock Value Entry Type"; Rec."Stock Value Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stock Value Entry Type.';
                }
                field(Expected; Rec.Expected)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry is expected.';
                }
                field(Positive; Rec.Positive)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry is positive.';
                }
                field(Adjustment; Rec.Adjustment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry is an adjustment.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079218; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079217; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Navigate")
            {
                ApplicationArea = All;
                Caption = '&Navigate';
                Tooltip = '&Navigate';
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
                Caption = 'Ent&ry';
                Image = Entry;
                action("&Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Caption = '&Item Ledger Entries';
                    Tooltip = '&Item Ledger Entries';
                    Image = ItemLedger;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Entry No." = FIELD("Item Ledger Entry No.");
                    ShortCutKey = 'Ctrl+F7';
                }
                action("&Value Entries")
                {
                    ApplicationArea = All;
                    Caption = '&Value Entries';
                    Tooltip = '&Value Entries';
                    Image = ValueLedger;
                    RunObject = Page "Value Entries";
                    RunPageLink = "Item Ledger Entry No." = FIELD("Item Ledger Entry No.");
                    RunPageView = SORTING("Item Ledger Entry No.");
                    ShortCutKey = 'Ctrl+F7';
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
        ObjTransl_LT: Record "Object Translation";
        Item_LT: Record Item;
        Location_LT: Record Location;
        SourceTableName_L: Text[100];
        SourceFilter_L: Text[200];
        Description_L: Text[100];
    begin
        Description_L := '';

        case true of
            Rec.GetFilter("Item Ledger Entry No.") <> '':
                begin
                    SourceTableName_L := ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 32);
                    SourceFilter_L := Rec.GetFilter("Item Ledger Entry No.");
                end;
            Rec.GetFilter("Item No.") <> '':
                begin
                    SourceTableName_L := ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 27);
                    SourceFilter_L := Rec.GetFilter("Item No.");
                    if MaxStrLen(Item_LT."No.") >= StrLen(SourceFilter_L) then
                        if Item_LT.Get(SourceFilter_L) then
                            Description_L := Item_LT.Description;
                end;
            Rec.GetFilter("Location Code") <> '':
                begin
                    SourceTableName_L := ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 14);
                    SourceFilter_L := Rec.GetFilter("Location Code");
                    if MaxStrLen(Location_LT.Code) >= StrLen(SourceFilter_L) then
                        if Location_LT.Get(SourceFilter_L) then
                            Description_L := Location_LT.Name;
                end;
        end;

        exit(StrSubstNo('%1 %2 %3', SourceTableName_L, SourceFilter_L, Description_L));
    end;
}

