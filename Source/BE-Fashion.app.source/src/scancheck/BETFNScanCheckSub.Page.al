/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
page 5407683 "BET FN Scan Check Sub"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Scan Check Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec.Indentation;
                IndentationControls = "Item No.", "Item Description";
                ShowAsTree = true;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                    StyleExpr = StyleNormalField_G;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the value of the Item Description field.';
                    StyleExpr = StyleNormalField_G;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the value of the Colour field.';
                    StyleExpr = StyleNormalField_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the value of the Size Run field.';
                    StyleExpr = StyleNormalField_G;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the value of the Size field.';
                    StyleExpr = StyleNormalField_G;
                }
                field("Qty. Expected"; Rec."Qty. Expected")
                {
                    ToolTip = 'Specifies the value of the Qty. Expected field.';
                    StyleExpr = StyleQtyField_G;
                }
                field("Qty. Recorded"; Rec."Qty. Recorded")
                {
                    ToolTip = 'Specifies the value of the Qty. Recorded field.';
                    StyleExpr = StyleQtyField_G;
                }
                field("Qty. Difference"; Rec."Qty. Difference")
                {
                    ToolTip = 'Specifies the value of the Qty. Difference field.';
                    StyleExpr = StyleQtyField_G;
                }
                field("Has Difference"; Rec."Has Difference")
                {
                    ToolTip = 'Specifies the value of the Has Difference field.';
                    StyleExpr = StyleQtyField_G;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the value of the Serial No. field.';
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the value of the Lot No. field.';
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the value of the EAN-Code field.';
                    StyleExpr = StyleNormalField_G;
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the value of the Comment field.';
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("Line Type"; Rec."Scan Line Type")
                {
                    ToolTip = 'Specifies the value of the Line Type field.';
                    StyleExpr = StyleNormalField_G;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("New Location Code"; Rec."New Location Code")
                {
                    ToolTip = 'Specifies the value of the New Location Code field.';
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(FilterItem)
            {
                Caption = 'Artikelsummen';
                ToolTip = 'Artikelsummen';
                Visible = SumItem_G;
                Image = Filter;

                trigger OnAction()
                begin
                    FilterLines(1, true);
                end;
            }
            action(FilterColour)
            {
                Caption = 'Farbsummen';
                ToolTip = 'Farbsummen';
                Visible = SumColour_G;
                Image = Filter;

                trigger OnAction()
                begin
                    FilterLines(2, true);
                end;
            }
            action(FilterVariant)
            {
                Caption = 'Variantensumme';
                ToolTip = 'Variantensumme';
                Visible = SumVariant_G;
                Image = Filter;

                trigger OnAction()
                begin
                    FilterLines(3, true);
                end;
            }
            action(FilterIdent)
            {
                Caption = 'SKU';
                ToolTip = 'SKU';
                Visible = ShowTree_G;
                Image = Filter;

                trigger OnAction()
                begin
                    FilterLines(4, true);
                end;
            }
            action(FilterTree)
            {
                Caption = 'Baumansicht';
                ToolTip = 'Baumansicht';
                Visible = ShowTree_G;
                Image = Filter;

                trigger OnAction()
                begin
                    FilterLines(0, true);
                end;
            }
            action(ShowOnlyDifference)
            {
                Caption = 'Show only differences';
                ToolTip = 'Show only differences';
                Visible = ShowDifferenceFct_G;
                Image = ShowSelected;

                trigger OnAction()
                begin
                    FilterDifferences(true);
                end;
            }
            action(ShowAll)
            {
                Caption = 'Show all';
                ToolTip = 'Show all';
                Visible = ShowAllFct_G;
                Image = FilterLines;

                trigger OnAction()
                begin
                    FilterDifferences(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetStyle();
    end;

    var
        ShowAllFct_G: Boolean;
        ShowDifferenceFct_G: Boolean;
        ShowTree_G: Boolean;
        SumColour_G: Boolean;
        SumItem_G: Boolean;
        SumVariant_G: Boolean;
        LineView_G: Option Tree,Item,Colour,Variant,SKU;
        StyleNormalField_G: Text;
        StyleQtyField_G: Text;

    local procedure FilterLines(LineType_P: Option Tree,Item,Colour,Variant,SKU; Update_P: Boolean)
    begin
        Rec.FilterGroup(2);
        case LineType_P of
            LineType_P::Tree:
                Rec.SetRange("Scan Line Type");
            LineType_P::Item:
                Rec.SetRange("Scan Line Type", Rec."Scan Line Type"::Item);
            LineType_P::Colour:
                Rec.SetRange("Scan Line Type", Rec."Scan Line Type"::Colour);
            LineType_P::Variant:
                Rec.SetRange("Scan Line Type", Rec."Scan Line Type"::Variant);
            LineType_P::SKU:
                Rec.SetRange("Scan Line Type", Rec."Scan Line Type"::SKU);
        end;
        Rec.FilterGroup(0);
        LineView_G := LineType_P;
        if Update_P then
            CurrPage.Update(false);
    end;

    local procedure FilterDifferences(FilterDifference_P: Boolean)
    begin
        Rec.FilterGroup(2);
        if FilterDifference_P then
            Rec.SetRange("Has Difference", true)
        else
            Rec.SetRange("Has Difference");
        Rec.FilterGroup(0);
        ShowDifferenceFct_G := not FilterDifference_P;
        ShowAllFct_G := FilterDifference_P;
        CurrPage.Update(false);
    end;

    local procedure SetVisibility(SourceType_P: Integer)
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
    begin
        SumItem_G := false;
        SumColour_G := false;
        SumVariant_G := false;
        if ScanCheckSourceTable_LT.Get(SourceType_P) then begin
            SumItem_G := ScanCheckSourceTable_LT."Scan Check Sum Item";
            SumColour_G := ScanCheckSourceTable_LT."Scan Check Sum Item Colour";
            SumVariant_G := ScanCheckSourceTable_LT."Scan Check Sum Item Variant";
        end;
        ShowTree_G := SumItem_G or SumColour_G or SumVariant_G;
    end;

    procedure UpdateSubFilter(SourceType_P: Integer)
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
    begin
        if ScanCheckSourceTable_LT.Get(SourceType_P) then
            FilterLines(ScanCheckSourceTable_LT."Default View", false);

        SetVisibility(SourceType_P);
        ShowDifferenceFct_G := true;
        ShowAllFct_G := false;
        CurrPage.Update(false);
    end;

    procedure UpdateSubPage()
    begin
        CurrPage.Update();
    end;

    local procedure GetStyle()
    begin
        //Mengenfelder
        case true of
            Rec."Qty. Difference" > 0:
                StyleQtyField_G := 'StrongAccent';
            Rec."Qty. Difference" = 0:
                StyleQtyField_G := 'Favorable';
            Rec."Qty. Difference" < 0:
                StyleQtyField_G := 'Attention'
        end;

        //Restliche Felder
        if LineView_G <> LineView_G::Tree then
            StyleNormalField_G := 'Standard'
        else
            case Rec."Scan Line Type" of
                Rec."Scan Line Type"::Item:
                    StyleNormalField_G := 'StrongAccent';
                Rec."Scan Line Type"::Colour:
                    StyleNormalField_G := 'StandardAccent';
                Rec."Scan Line Type"::Variant:
                    StyleNormalField_G := 'StandardAccent';
                Rec."Scan Line Type"::SKU:
                    StyleNormalField_G := 'Standard';
            end;
    end;
}