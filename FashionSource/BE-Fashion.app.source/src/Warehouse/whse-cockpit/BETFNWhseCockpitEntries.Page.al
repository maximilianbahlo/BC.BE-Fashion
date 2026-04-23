page 5594069 "BET FN Whse. Cockpit Entries"
{
    Caption = 'Warehouse Entries';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Warehouse Entry";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field(Control5079220; Rec.GetFilters())
            {
                CaptionClass = Format(Rec.GetFilters());
                Editable = false;
                ShowCaption = false;
                Style = Unfavorable;
                StyleExpr = true;
                ToolTip = 'Specifies the Filters.';
            }
            repeater(Control5079219)
            {
                FreezeColumn = EntryNo;
                field(RegisteringDate; Rec."Registering Date")
                {
                    ToolTip = 'Specifies the Registering Date.';
                }
                field(EntryNo; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                    Visible = false;
                }
                field(EntryType; Rec."Entry Type")
                {
                    ToolTip = 'Specifies the Entry Type.';
                }
                field(WhseDocumentType; Rec."Whse. Document Type")
                {
                    ToolTip = 'Specifies the Whse. Document Type.';
                }
                field(LocationCode; Rec."Location Code")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Location Code.';
                }
                field(ZoneCode; Rec."Zone Code")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Zone Code.';
                }
                field(BinCode; Rec."Bin Code")
                {
                    ToolTip = 'Specifies the Bin Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                }
                field(VariantCode; Rec."Variant Code")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Variant Code.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field(SizeRun; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the Size Run Code.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the Size Code.';
                }
                field(QtyBase; Rec."Qty. (Base)")
                {
                    ToolTip = 'Specifies the Qty. (Base).';
                }
                field(RemainingQuantityBase; Rec."BET FN Remaining Quantity Base")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47924 - Not useful anymore since BC14';
                    ObsoleteTag = '27.4';
                    Visible = false;
                }
                field(SourceType; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field(SourceNo; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No..';
                }
            }
        }
    }

    actions
    {
    }

    procedure UpdateFilters(LocationCode_P: Code[10])
    begin
        Rec.FilterGroup(2);
        if LocationCode_P <> Rec.GetFilter("Location Code") then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetFilter("Location Code", LocationCode_P);
        end;
        Rec.FilterGroup(0);

        if Rec.FindFirst() then
            Rec.FindLast();

        CurrPage.Update(false);
    end;
}

