page 5232589 "Stock Value Entries"
{
    // BEDAV USC 15.11.12
    // BEDAV USC 03.06.13 Feld Document No. und Funktion Navigate
    // BEADV TK 21.06.13 Feld Reduction Qty.
    // BEDAV SF 22.04.15 Felder ein/ausblenden

    Caption = 'Stock Value Entries';
    DataCaptionExpression = GetCaption();
    Editable = false;
    PageType = List;
    SourceTable = "Stock Value Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Item Ledger Entry Type"; "Item Ledger Entry Type")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("EAN-Code"; "EAN-Code")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Equation Location Code"; "Equation Location Code")
                {
                    Visible = false;
                }
                field("Valued Quantity"; "Valued Quantity")
                {
                }
                field("Valuation Price"; "Valuation Price")
                {
                }
                field("Sales Stock Value"; "Sales Stock Value")
                {
                }
                field("Reduction Quantity"; "Reduction Quantity")
                {
                    DecimalPlaces = 0 : 5;
                }
                field("Reduction (Expected)"; "Reduction (Expected)")
                {
                }
                field("Reduction (Actual)"; "Reduction (Actual)")
                {
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                }
                field("Stock Value Entry Type"; "Stock Value Entry Type")
                {
                }
                field(Expected; Expected)
                {
                }
                field(Positive; Positive)
                {
                }
                field(Adjustment; Adjustment)
                {
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            action("&Navigate")
            {
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Navigate_LP: Page Navigate;
                begin
                    Navigate_LP.SetDoc("Posting Date", "Document No.");
                    Navigate_LP.Run();
                end;
            }
            group("Ent&ry")
            {
                Caption = 'Ent&ry';
                Image = Entry;
                action("&Item Ledger Entries")
                {
                    Caption = '&Item Ledger Entries';
                    Image = ItemLedger;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Entry No." = FIELD("Item Ledger Entry No.");
                    ShortCutKey = 'Ctrl+F7';
                }
                action("&Value Entries")
                {
                    Caption = '&Value Entries';
                    Image = ValueLedger;
                    RunObject = Page "Value Entries";
                    RunPageLink = "Item Ledger Entry No." = FIELD("Item Ledger Entry No.");
                    RunPageView = SORTING("Item Ledger Entry No.");
                    ShortCutKey = 'Ctrl+F7';
                }
            }
        }
    }

    [Scope('OnPrem')]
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
            GetFilter("Item Ledger Entry No.") <> '':
                begin
                    SourceTableName_L := ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 32);
                    SourceFilter_L := GetFilter("Item Ledger Entry No.");
                end;
            GetFilter("Item No.") <> '':
                begin
                    SourceTableName_L := ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 27);
                    SourceFilter_L := GetFilter("Item No.");
                    if MaxStrLen(Item_LT."No.") >= StrLen(SourceFilter_L) then
                        if Item_LT.Get(SourceFilter_L) then
                            Description_L := Item_LT.Description;
                end;
            GetFilter("Location Code") <> '':
                begin
                    SourceTableName_L := ObjTransl_LT.TranslateObject(ObjTransl_LT."Object Type"::Table, 14);
                    SourceFilter_L := GetFilter("Location Code");
                    if MaxStrLen(Location_LT.Code) >= StrLen(SourceFilter_L) then
                        if Location_LT.Get(SourceFilter_L) then
                            Description_L := Location_LT.Name;
                end;
        end;

        exit(StrSubstNo('%1 %2 %3', SourceTableName_L, SourceFilter_L, Description_L));
    end;
}

